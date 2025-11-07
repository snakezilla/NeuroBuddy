// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Routine _$RoutineFromJson(Map<String, dynamic> json) => Routine(
  id: json['id'] as String,
  title: json['title'] as String,
  steps: (json['steps'] as List<dynamic>)
      .map((e) => RoutineStep.fromJson(e as Map<String, dynamic>))
      .toList(),
  retriesPerStep: (json['retriesPerStep'] as num?)?.toInt() ?? 2,
);

Map<String, dynamic> _$RoutineToJson(Routine instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'steps': instance.steps.map((e) => e.toJson()).toList(),
  'retriesPerStep': instance.retriesPerStep,
};

RoutineStep _$RoutineStepFromJson(Map<String, dynamic> json) => RoutineStep(
  id: json['id'] as String,
  prompt: json['prompt'] as String,
  goal: json['goal'] as String,
  hints:
      (json['hints'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  completionKeywords:
      (json['completionKeywords'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const ['done', 'finished'],
  isComplete: json['isComplete'] as bool? ?? false,
);

Map<String, dynamic> _$RoutineStepToJson(RoutineStep instance) =>
    <String, dynamic>{
      'id': instance.id,
      'prompt': instance.prompt,
      'goal': instance.goal,
      'hints': instance.hints,
      'completionKeywords': instance.completionKeywords,
      'isComplete': instance.isComplete,
    };
