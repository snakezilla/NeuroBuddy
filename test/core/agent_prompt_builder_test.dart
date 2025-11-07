import 'package:flutter_test/flutter_test.dart';

import 'package:neurobuddy/core/llm/agent_prompt_builder.dart';
import 'package:neurobuddy/core/models/routine.dart';

void main() {
  test('agent prompt includes step definition and rag snippets', () {
    const builder = AgentPromptBuilder();
    final step = RoutineStep(
      id: 'prep',
      prompt: 'Grab tools',
      goal: 'Child has toothbrush and paste.',
      hints: ['Hint A'],
      completionKeywords: ['done'],
    );

    final prompt = builder.build(
      step: step,
      utterance: 'I cannot find the brush',
      ragSnippets: ['Brush is in the blue cup'],
    );

    expect(prompt, contains('Grab tools'));
    expect(prompt, contains('Child has toothbrush and paste.'));
    expect(prompt, contains('Brush is in the blue cup'));
    expect(prompt, contains('Child said: I cannot find the brush'));
  });
}
