import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../common/utils/logger.dart';
import '../../../core/audio/audio_recorder.dart';
import '../../../core/llm/agent_prompt_builder.dart';
import '../../../core/llm/llm_client.dart';
import '../../../core/memory/memory_store.dart';
import '../../../core/models/message.dart';
import '../../../core/models/routine.dart';
import '../../../core/rag/rag_service.dart';
import '../../../core/stt/stt_service.dart';
import '../../../core/tts/tts_service.dart';
import '../data/routine_repository.dart';
import '../data/rag_documents.dart';

import '../../../core/rag/vector_store.dart';
import '../../../core/rag/embeddings.dart';
import '../../../core/env/env.dart';

const routineSystemPrompt =
    '''You are a calm, literal routine coach for a child. Speech only. Keep responses under 8 seconds.
Stay on the current step. Do not switch steps until the child confirms.
If the child is stuck, give a tiny hint or break the step into a smaller action.
Use simple language. Avoid questions with more than one idea.
If the child asks off-topic, say you will return to the routine after this step.''';

const _errorSentinel = Object();

class RoutineState {
  const RoutineState({
    this.isListening = false,
    this.isSpeaking = false,
    this.currentStepIndex = 0,
    this.captions = '',
    this.error,
    this.waveformLevel = 0,
    this.routine,
  });

  final bool isListening;
  final bool isSpeaking;
  final int currentStepIndex;
  final String captions;
  final String? error;
  final double waveformLevel;
  final Routine? routine;

  bool get isComplete =>
      routine != null && currentStepIndex >= routine!.steps.length;

  RoutineState copyWith({
    bool? isListening,
    bool? isSpeaking,
    int? currentStepIndex,
    String? captions,
    Object? error = _errorSentinel,
    double? waveformLevel,
    Routine? routine,
  }) {
    return RoutineState(
      isListening: isListening ?? this.isListening,
      isSpeaking: isSpeaking ?? this.isSpeaking,
      currentStepIndex: currentStepIndex ?? this.currentStepIndex,
      captions: captions ?? this.captions,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
      waveformLevel: waveformLevel ?? this.waveformLevel,
      routine: routine ?? this.routine,
    );
  }
}

final audioRecorderProvider = Provider<CoachAudioRecorder>(
  (ref) => CoachAudioRecorder(),
);

final sttServiceProvider = Provider<SttService>((ref) => SpeechToTextService());

final ttsServiceProvider = Provider<TtsService>((ref) {
  final env = ref.watch(envProvider);
  final fallback = FlutterTtsService();
  if (env.hasElevenLabs) {
    final elevenLabs = ElevenLabsTtsService(
      apiKey: env.elevenLabsKey!,
      voiceId: env.elevenLabsVoiceId!,
    );
    return CompositeTtsService(primary: elevenLabs, fallback: fallback);
  }
  return fallback;
});

final memoryStoreProvider = Provider<MemoryStore>(
  (ref) => MemoryStore.create(),
);

final vectorStoreProvider = Provider<VectorStore>(
  (ref) => VectorStore.create(),
);

final embeddingsServiceProvider = Provider<EmbeddingsService>(
  (ref) => EmbeddingsService(ref.watch(llmClientProvider)),
);

final ragServiceProvider = Provider<RagService>(
  (ref) => RagService(
    ref.watch(vectorStoreProvider),
    ref.watch(embeddingsServiceProvider),
  ),
);

final llmClientProvider = Provider<LlmClient>(
  (ref) => LlmClient(ref.watch(envProvider)),
);

final agentPromptBuilderProvider = Provider<AgentPromptBuilder>(
  (ref) => const AgentPromptBuilder(),
);

final routineRepositoryProvider = Provider<RoutineRepository>(
  (ref) => RoutineRepository(ref.watch(memoryStoreProvider)),
);

final routineControllerProvider =
    StateNotifierProvider<RoutineController, RoutineState>((ref) {
      final controller = RoutineController(
        routineRepository: ref.watch(routineRepositoryProvider),
        sttService: ref.watch(sttServiceProvider),
        ttsService: ref.watch(ttsServiceProvider),
        audioRecorder: ref.watch(audioRecorderProvider),
        llmClient: ref.watch(llmClientProvider),
        ragService: ref.watch(ragServiceProvider),
        memoryStore: ref.watch(memoryStoreProvider),
        documents: routineDocuments,
        promptBuilder: ref.watch(agentPromptBuilderProvider),
      );

      ref.onDispose(() {
        controller.stopListening();
      });

      unawaited(controller.initialize());
      return controller;
    });

class RoutineController extends StateNotifier<RoutineState> {
  RoutineController({
    required this.routineRepository,
    required this.sttService,
    required this.ttsService,
    required this.audioRecorder,
    required this.llmClient,
    required this.ragService,
    required this.memoryStore,
    required this.documents,
    required this.promptBuilder,
  }) : super(const RoutineState());

  final RoutineRepository routineRepository;
  final SttService sttService;
  final TtsService ttsService;
  final CoachAudioRecorder audioRecorder;
  final LlmClient llmClient;
  final RagService ragService;
  final MemoryStore memoryStore;
  final List<RagSeedDocument> documents;
  final AgentPromptBuilder promptBuilder;

  bool _initialized = false;
  bool _ragSeeded = false;
  Completer<void>? _speakCompleter;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }
    _initialized = true;

    if (!_ragSeeded) {
      await ragService.seedDocuments(documents);
      _ragSeeded = true;
    }

    final routine = await routineRepository.loadRoutine();
    final progress = await routineRepository.loadProgress();
    final safeIndex = progress.clamp(0, routine.steps.length);

    state = state.copyWith(routine: routine, currentStepIndex: safeIndex);
    if (!state.isComplete) {
      await _speakCurrentStep();
    }
    await startListening();
  }

  Future<void> startListening() async {
    if (state.isListening) {
      return;
    }
    state = state.copyWith(isListening: true, error: null);
    await audioRecorder.start(
      onAmplitude: (level) {
        state = state.copyWith(waveformLevel: level);
      },
    );
    try {
      await sttService.start(
        onPartial: (text) => state = state.copyWith(captions: text),
        onFinal: (text) {
          if (text.isEmpty) {
            return;
          }
          unawaited(nextAgentTurn(text));
        },
      );
    } catch (error, stack) {
      appLogger.e('Failed to start listening', error: error, stackTrace: stack);
      state = state.copyWith(error: 'Could not hear you. Try again.');
    }
  }

  Future<void> stopListening() async {
    if (!state.isListening) {
      return;
    }
    await audioRecorder.stop();
    await sttService.stop();
    state = state.copyWith(isListening: false, waveformLevel: 0);
  }

  Future<void> nextAgentTurn(String userUtterance) async {
    await stopListening();
    final routine = state.routine;
    if (routine == null || state.isComplete) {
      return;
    }

    final step = routine.getStep(state.currentStepIndex);
    await memoryStore.appendMessage(
      sessionId: routineRepository.sessionId,
      role: MessageRole.user.name,
      content: userUtterance,
    );

    try {
      final ragContext = await ragService.retrieve(
        '${step.prompt}\n$userUtterance',
      );
      final contextMessages = await memoryStore.getContext(
        sessionId: routineRepository.sessionId,
        limit: 6,
      );
      final history = contextMessages
          .map(
            (entry) => Message(
              role: entry.role == MessageRole.assistant.name
                  ? MessageRole.assistant
                  : MessageRole.user,
              content: entry.content,
              timestamp: entry.timestamp,
            ),
          )
          .toList();

      final userPrompt = promptBuilder.build(
        step: step,
        utterance: userUtterance,
        ragSnippets: ragContext,
      );
      final response = await _callLlm(history, userPrompt);

      await memoryStore.appendMessage(
        sessionId: routineRepository.sessionId,
        role: MessageRole.assistant.name,
        content: response,
      );

      await _speakResponse(response);
      _maybeAdvanceStep(userUtterance, step);
    } catch (error, stack) {
      appLogger.e('Agent turn failed', error: error, stackTrace: stack);
      state = state.copyWith(error: 'I will try again.');
    } finally {
      await startListening();
    }
  }

  Future<void> repeatStep() => _speakCurrentStep();

  Future<String> _callLlm(List<Message> history, String prompt) async {
    try {
      final response = await llmClient.chat(
        system: routineSystemPrompt,
        history: history,
        user: prompt,
      );
      return _trimResponse(response);
    } catch (_) {
      // Retry once as requested.
      final response = await llmClient.chat(
        system: routineSystemPrompt,
        history: history,
        user: prompt,
      );
      return _trimResponse(response);
    }
  }

  Future<void> _speakCurrentStep() async {
    final routine = state.routine;
    if (routine == null || state.isComplete) {
      return;
    }
    final step = routine.getStep(state.currentStepIndex);
    await _speakResponse(step.prompt);
  }

  Future<void> _speakResponse(String text) async {
    _speakCompleter?.complete();
    _speakCompleter = Completer<void>();
    state = state.copyWith(isSpeaking: true, captions: text, error: null);
    try {
      await ttsService.speak(text);
    } catch (error, stack) {
      appLogger.e('TTS failure', error: error, stackTrace: stack);
      state = state.copyWith(error: 'Voice is busy. Showing text.');
    } finally {
      state = state.copyWith(isSpeaking: false);
      _speakCompleter?.complete();
    }
  }

  void _maybeAdvanceStep(String utterance, RoutineStep currentStep) {
    final normalized = utterance.toLowerCase();
    final matched = currentStep.completionKeywords.any(normalized.contains);
    if (!matched) {
      return;
    }

    final routine = state.routine;
    if (routine == null) {
      return;
    }

    final nextIndex = (state.currentStepIndex + 1).clamp(
      0,
      routine.steps.length,
    );
    state = state.copyWith(currentStepIndex: nextIndex);
    unawaited(routineRepository.saveProgress(nextIndex));
    if (nextIndex >= routine.steps.length) {
      unawaited(_speakResponse('Routine complete. Amazing focus.'));
    } else {
      unawaited(_speakCurrentStep());
    }
  }

  String _trimResponse(String text) {
    final words = text.split(RegExp(r'\s+'));
    if (words.length <= 25) {
      return text.trim();
    }
    return words.take(25).join(' ').trim();
  }
}
