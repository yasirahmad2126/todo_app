class Task{
  final String id;
  final String crearedTime;
  final String title;
  final String description;

  Task({required this.id, required this.crearedTime, required this.title, required this.description});

  factory Task.fromJson(Map<String,dynamic> json){
    return Task(
        id: json['id'],
        crearedTime: json['createdTime'],
        title: json['title'],
        description: json['description']
    );
  }
}