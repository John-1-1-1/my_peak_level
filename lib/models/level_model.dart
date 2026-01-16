class Level {
  final String title;
  final String description;
  final int stepGoal;
  final bool isLocked;

  Level({
    required this.title,
    required this.description,
    required this.stepGoal,
    this.isLocked = false,
  });
}