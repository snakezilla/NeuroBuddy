import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/widgets/mic_button.dart';
import '../../../common/widgets/waveform_view.dart';
import '../application/routine_controller.dart';

class RoutineScreen extends ConsumerWidget {
  const RoutineScreen({super.key});

  static const routeName = 'routine';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<RoutineState>(routineControllerProvider, (previous, next) {
      final message = next.error;
      if (message != null && message != previous?.error) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(message),
              behavior: SnackBarBehavior.floating,
            ),
          );
      }
    });

    final state = ref.watch(routineControllerProvider);
    final controller = ref.read(routineControllerProvider.notifier);
    return RoutineCoachView(
      state: state,
      onMicTap: () {
        if (state.isListening) {
          controller.stopListening();
        } else {
          controller.startListening();
        }
      },
      onRepeat: () => controller.repeatStep(),
    );
  }
}

class RoutineCoachView extends StatelessWidget {
  const RoutineCoachView({
    super.key,
    required this.state,
    required this.onMicTap,
    required this.onRepeat,
  });

  final RoutineState state;
  final VoidCallback onMicTap;
  final VoidCallback onRepeat;

  @override
  Widget build(BuildContext context) {
    final steps = state.routine?.steps ?? const [];
    final title = state.routine?.title ?? 'Routine';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _ProgressDots(
                total: steps.length,
                currentIndex: state.currentStepIndex,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            WaveformView(
                              level: state.waveformLevel,
                              isListening: state.isListening,
                            ),
                            const SizedBox(height: 24),
                            Card(
                              elevation: 0,
                              color: Colors.grey.shade100,
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Text(
                                  state.captions.isEmpty
                                      ? 'Tap the microphone and tell me when you are ready.'
                                      : state.captions,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                              ),
                            ),
                            const SizedBox(height: 32),
                            MicButton(
                              isActive: state.isListening,
                              isSpeaking: state.isSpeaking,
                              onPressed: onMicTap,
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: onRepeat,
                              child: const Text('Repeat Step'),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              state.isListening ? 'Listening…' : 'Tap to speak',
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressDots extends StatelessWidget {
  const _ProgressDots({required this.total, required this.currentIndex});

  final int total;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        final isComplete = currentIndex > index;
        final isCurrent = currentIndex == index;
        final color = isComplete
            ? Colors.green
            : isCurrent
            ? Colors.blueAccent
            : Colors.grey.shade300;
        return AnimatedContainer(
          key: ValueKey('progress_dot_$index'),
          duration: const Duration(milliseconds: 200),
          width: isCurrent ? 24 : 16,
          height: 16,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
        );
      }),
    );
  }
}
