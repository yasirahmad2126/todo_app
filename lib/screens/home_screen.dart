import 'dart:async';
import 'package:flutter/material.dart';
import 'package:todo_app/models/task_model.dart';
import 'package:todo_app/todo_bloc.dart';
import '../widgets/todo_dialog.dart';
import '../widgets/todo_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final toDoBloc = ToDoBloc();
  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 1), (timer) {
      toDoBloc.fetchTasks();
    });
  }
  @override
  void dispose() {
    toDoBloc.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ToDo'), backgroundColor: Colors.deepOrange),
      backgroundColor: Colors.grey[200],
      body: StreamBuilder<List<Task>>(
        stream: toDoBloc.tasks,
        builder: (context, snapshot) {
          if(snapshot.hasData){
            List<Task> tasks = snapshot.data!;
            if(tasks.isEmpty){
              return Center(child: Text('You don\'t have task', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green),),);
            }
            else{
              return ListView.separated(
                itemBuilder: (context, index) {
                  return Container(
                      padding: EdgeInsets.all(10),
                      color: Colors.white,
                      child: TodoWidget());
                },
                padding: EdgeInsets.all(16),
                separatorBuilder: (context, index) => SizedBox(height: 8),
                itemCount: tasks.length,
              );
            }

          }
          else{
           return Center(child: Text('NO DATA FROM API', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.orange),),);
          }
        }
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: Colors.black,
        child: Icon(Icons.add),
        onPressed:
            () => showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => TodoDialog(),
            ),
      ),
    );
  }
}
