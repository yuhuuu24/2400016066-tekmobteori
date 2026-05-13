class Task {

  String title;
  String description;
  String deadline;
  bool isDone;

  Task({
    required this.title,
    required this.description,
    required this.deadline,
    this.isDone = false,
  });

  Map<String, dynamic> toJson() {

    return {

      'title': title,
      'description': description,
      'deadline': deadline,
      'isDone': isDone,
    };
  }

  factory Task.fromJson(
      Map<String, dynamic> json) {

    return Task(

      title: json['title'],

      description:
          json['description'],

      deadline:
          json['deadline'],

      isDone:
          json['isDone'],
    );
  }
}