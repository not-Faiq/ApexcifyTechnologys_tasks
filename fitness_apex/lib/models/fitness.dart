// model for a fitness record
class Fitness {
  final int? id;
  final String date; // yyyy-mm-dd
  final int steps;
  final int workoutMinutes;
  final int calories;

  Fitness({
    this.id,
    required this.date,
    required this.steps,
    required this.workoutMinutes,
    required this.calories,
  });

  factory Fitness.fromMap(Map<String, dynamic> map) {
    return Fitness(
      id: map['id'] as int?,
      date: map['date'] as String,
      steps: map['steps'] as int,
      workoutMinutes: map['workoutMinutes'] as int,
      calories: map['calories'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'steps': steps,
      'workoutMinutes': workoutMinutes,
      'calories': calories,
    };
  }
}
