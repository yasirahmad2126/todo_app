import 'package:flutter/material.dart';

class TodoFormWidget extends StatefulWidget {
  const TodoFormWidget({
    super.key,
    required this.title,
    required this.description,
    required this.onChangedTitle,
    required this.onChangedDescription,
    required this.onSave,
  });
  final String title;
  final String description;
  final ValueChanged<String> onChangedTitle;
  final ValueChanged<String> onChangedDescription;
  final VoidCallback onSave;

  @override
  State<TodoFormWidget> createState() => _TodoFormWidgetState();
}

class _TodoFormWidgetState extends State<TodoFormWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          decoration: InputDecoration(
            border: UnderlineInputBorder(),
            labelText: 'Title',
          ),
          initialValue: widget.title,
          validator: (title) {
            if (title!.isEmpty) {
              return 'The title cannot be empty';
            }
            return null;
          },
          onChanged: widget.onChangedTitle,
          maxLines: 1,
        ),
        SizedBox(height: 10),
        TextFormField(
          decoration: InputDecoration(
            border: UnderlineInputBorder(),
            labelText: 'Description',
          ),
          initialValue: widget.title,
          validator: (desc) {
            if (desc!.isEmpty) {
              return 'The Description cannot be empty';
            }
            return null;
          },
          onChanged: widget.onChangedTitle,
          maxLines: 3,
        ),
        SizedBox(height: 18),
        ElevatedButton(
          onPressed: widget.onSave,
          child: Text(
            'Save',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.black)
          ),
        ),
      ],
    );
  }
}
