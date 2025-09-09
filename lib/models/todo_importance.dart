enum TodoImportance {
  none('none', 0),
  low('low', 1),
  medium('medium', 2),
  high('high', 3);

  const TodoImportance(this.label, this.priority);
  final String label;
  final int priority;
}
