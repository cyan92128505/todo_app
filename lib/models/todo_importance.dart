enum TodoImportance {
  none('None', 0),
  low('Low', 1),
  medium('Medium', 2),
  high('High', 3);

  final String label;

  final int priority;

  const TodoImportance(this.label, this.priority);

  String get displayPriority {
    return "!" * priority;
  }
}
