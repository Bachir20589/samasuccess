class Goal {
  Goal({required this.id, required this.title});

  final String id;
  String title;

  Map<String, dynamic> toJson() => {'id': id, 'title': title};

  factory Goal.fromJson(Map<String, dynamic> j) =>
      Goal(id: j['id'] as String, title: j['title'] as String);
}

class Task {
  Task({
    required this.id,
    required this.title,
    required this.minutes,
    this.goalId,
    this.done = false,
  });

  final String id;
  String title;
  int minutes;
  String? goalId;
  bool done;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'minutes': minutes,
        'goalId': goalId,
        'done': done,
      };

  factory Task.fromJson(Map<String, dynamic> j) => Task(
        id: j['id'] as String,
        title: j['title'] as String,
        minutes: j['minutes'] as int,
        goalId: j['goalId'] as String?,
        done: j['done'] as bool,
      );
}
