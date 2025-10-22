import 'package:flutter/material.dart';
import 'package:todo_app/widgets/todo_form_widget.dart';

class TodoDialog extends StatelessWidget {
  const TodoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Add Todo',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          TodoFormWidget(
            title: '',
            description: '',
            onChangedTitle: (String value) {},
            onChangedDescription: (String value) {},
            onSave: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
