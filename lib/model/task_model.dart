class TaskModel {
  final String id;
  final String title;
  final String description;
  bool done = false;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.done,
  });

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    bool? done,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      done: done ?? this.done,
    );
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json["objectId"],
      title: json["title"],
      description: json["description"],
      done: json["done"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "objectId": id,
      "title": title,
      "description": description,
      "done": done,
    };
  }
}
