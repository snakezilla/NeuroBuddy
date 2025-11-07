import 'package:json_annotation/json_annotation.dart';

part 'routine.g.dart';

@JsonSerializable(explicitToJson: true)
class Routine {
  Routine({
    required this.id,
    required this.title,
    required this.steps,
    this.retriesPerStep = 2,
  });

  factory Routine.fromJson(Map<String, dynamic> json) =>
      _$RoutineFromJson(json);

  Map<String, dynamic> toJson() => _$RoutineToJson(this);

  final String id;
  final String title;
  final List<RoutineStep> steps;
  final int retriesPerStep;

  RoutineStep getStep(int index) => steps[index.clamp(0, steps.length - 1)];

  bool get isComplete => steps.every((step) => step.isComplete);
}

@JsonSerializable()
class RoutineStep {
  RoutineStep({
    required this.id,
    required this.prompt,
    required this.goal,
    this.hints = const [],
    this.completionKeywords = const ['done', 'finished'],
    this.isComplete = false,
  });

  factory RoutineStep.fromJson(Map<String, dynamic> json) =>
      _$RoutineStepFromJson(json);

  Map<String, dynamic> toJson() => _$RoutineStepToJson(this);

  final String id;
  final String prompt;
  final String goal;
  final List<String> hints;
  final List<String> completionKeywords;
  final bool isComplete;
}

final brushTeethRoutine = Routine(
  id: 'brush_teeth',
  title: 'Brush Teeth',
  steps: [
    RoutineStep(
      id: 'prep',
      prompt: 'Grab your toothbrush and toothpaste.',
      goal: 'Child has both tools in hand and is ready at the sink.',
      hints: [
        'Look near the sink or your toothbrush cup.',
        'Hold both toothbrush and toothpaste together.',
      ],
      completionKeywords: ['got it', 'ready', 'done', 'have it'],
    ),
    RoutineStep(
      id: 'paste',
      prompt: 'Squeeze a pea-sized dot of toothpaste onto the bristles.',
      goal: 'Paste is on the brush without a mess.',
      hints: [
        'Turn the cap slowly and set it where it will not fall.',
        'A pea-sized dot is tiny, like a small green pea.',
      ],
    ),
    RoutineStep(
      id: 'scrub_top',
      prompt: 'Brush the top teeth in tiny circles for 10 seconds.',
      goal: 'Top teeth are scrubbed with gentle circles.',
      hints: [
        'Count to ten slowly or hum a short tune.',
        'Use light circles so your gums stay comfy.',
      ],
    ),
    RoutineStep(
      id: 'scrub_bottom',
      prompt: 'Move to the bottom teeth and repeat the tiny circles.',
      goal: 'Bottom teeth get the same gentle scrubbing.',
      hints: [
        'Touch every tooth from left to right.',
        'If foam builds up, it means it is working.',
      ],
    ),
    RoutineStep(
      id: 'rinse',
      prompt: 'Rinse your mouth and toothbrush, then put everything back.',
      goal: 'Rinse leaves mouth fresh and tools ready for next time.',
      hints: [
        'Use a small sip of water, swish, and spit.',
        'Tap the toothbrush on the sink to shake off water.',
      ],
      completionKeywords: ['done', 'finished', 'all clean'],
    ),
  ],
);
