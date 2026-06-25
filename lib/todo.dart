import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo.freezed.dart';
part 'todo.g.dart';

@freezed
abstract class Todo with _$Todo {
  const factory Todo({
    required int id,
    required String todo,
    required bool completed,
    required int userId,
  }) = _Todo;

  factory Todo.fromJson(Map<String, dynamic> json) => _$TodoFromJson(json);
}

class TodoWithoutFreezed {
  const TodoWithoutFreezed({
    required this.id,
    required this.todo,
    required this.completed,
    required this.userId,
  });

  factory TodoWithoutFreezed.fromJson(Map<String, dynamic> json) {
    return TodoWithoutFreezed(
      id: json['id'] as int,
      todo: json['todo'] as String,
      completed: json['completed'] as bool,
      userId: json['userId'] as int,
    );
  }

  final int id;
  final String todo;
  final bool completed;
  final int userId;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'todo': todo,
      'completed': completed,
      'userId': userId,
    };
  }
}
