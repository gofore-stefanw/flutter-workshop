class Todo {
  const Todo({
    required this.id,
    required this.description,
    required this.isCompleted,
    required this.userId,
  });

  final int id;
  final String description;
  final bool isCompleted;
  final int userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Todo &&
            other.id == id &&
            other.description == description &&
            other.isCompleted == isCompleted &&
            other.userId == userId;
  }

  @override
  int get hashCode => Object.hash(id, description, isCompleted, userId);
}
