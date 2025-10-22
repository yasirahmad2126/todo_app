import 'package:rxdart/rxdart.dart';
import 'package:todo_app/models/task_model.dart';
import 'package:todo_app/repositories/task_repository.dart';

class ToDoBloc{
  final _tasks = BehaviorSubject<List<Task>>();
  final _taskRepository = TaskRepository();
  Stream<List<Task>> get tasks => _tasks.stream;

  fetchTasks() async {
    final tasks = await _taskRepository.getTasks();
    _tasks.sink.add(tasks);
  }

  createTasks(Task task) async{
    await _taskRepository.createTask(task);
    fetchTasks();
  }

  updateTask(Task task) async {
    await _taskRepository.updateTask(task);
    fetchTasks();
  }

  deleteTask(int taskId) async {
    await _taskRepository.deleteTask(taskId);
    fetchTasks();
  }

  dispose(){
    _tasks.close();
  }
}