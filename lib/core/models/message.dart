import 'package:json_annotation/json_annotation.dart';

part 'message.g.dart';

@JsonEnum()
enum MessageRole {
  system,
  user,
  assistant;

  String get wireValue => name;
}

@JsonSerializable()
class Message {
  Message({required this.role, required this.content, DateTime? timestamp})
    : timestamp = timestamp ?? DateTime.now();

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);

  Map<String, dynamic> toJson() => _$MessageToJson(this);

  final MessageRole role;
  final String content;
  final DateTime timestamp;
}
