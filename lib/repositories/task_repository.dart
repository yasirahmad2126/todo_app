import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:todo_app/models/task_model.dart';

class TaskRepository{
  final String baseUrl = 'http://10.0.2.2/todo';

  Future<List<Task>> getTasks() async{
  final response = await http.get(Uri.parse('$baseUrl/gettodo.php'));
  if(response.statusCode == 200){
    Iterable tasks = jsonDecode(response.body);
    return List<Task>.from(tasks.map((e) => Task.fromJson(e)));
  }
  else{
    throw Exception('Failed to get');
  }
  }

  Future<void> createTask(Task task) async{
    final response = await http.post(Uri.parse('$baseUrl/create.php'),
    body: {
      'createdTime': task.crearedTime,
      'title' : task.title,
      'description': task.description
    });
    if(response.statusCode != 200){
      throw Exception('Failed to create');
    }
  }
  Future<void> updateTask(Task task) async{
    final response = await http.post(Uri.parse('$baseUrl/update.php'),
        body: {
          'id': task.id,
          'title' : task.title,
          'description': task.description
        });
    if(response.statusCode != 200){
      throw Exception('Failed to update');
    }
  }

  Future<void> deleteTask(int taskId) async{
    final response = await http.post(Uri.parse('$baseUrl/delete.php'),
    body: {
      'id' : taskId.toString()
    });
    if(response.statusCode != 200){
      throw Exception('Failed to delete');
    }
  }
}