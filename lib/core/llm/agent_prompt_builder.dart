import '../models/routine.dart';

class AgentPromptBuilder {
  const AgentPromptBuilder();

  String build({
    required RoutineStep step,
    required String utterance,
    required List<String> ragSnippets,
  }) {
    final ragContext = ragSnippets.map((snippet) => '- $snippet').join('\n');
    final buffer = StringBuffer()
      ..writeln('Current step prompt: ${step.prompt}')
      ..writeln('Step goal: ${step.goal}')
      ..writeln('Hints: ${step.hints.join('; ')}')
      ..writeln('Completion keywords: ${step.completionKeywords.join(', ')}')
      ..writeln('Retrieved notes:\n$ragContext')
      ..writeln('Child said: $utterance');
    return buffer.toString();
  }
}
