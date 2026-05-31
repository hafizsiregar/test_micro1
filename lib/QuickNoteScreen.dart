import 'package:flutter/material.dart';
import 'package:test_micro/note.dart';

class QickNoteScreen extends StatefulWidget {
  const QickNoteScreen({super.key});

  @override
  State<QickNoteScreen> createState() => _QickNoteScreenState();
}

class _QickNoteScreenState extends State<QickNoteScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final List<Note> _notes = [];
  Color _selectedColor = Colors.red;

  void _saveNote() {
    if (_titleController.text.isEmpty) return;
    setState() {
      _notes.add(
        Note(
          _titleController.text,
          _contentController.text,
          _selectedColor,
          DateTime.now(),
        ),
      );
      _titleController.clear();
      _contentController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quick Notes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'Title'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _contentController,
              decoration: InputDecoration(labelText: 'Content'),
            ),
          ),
          DropdownButton<Color>(
            value: _selectedColor,
            items: [
              DropdownMenuItem(value: Colors.red, child: Text('Red')),
              DropdownMenuItem(value: Colors.green, child: Text('Green')),
              DropdownMenuItem(value: Colors.blue, child: Text('Blue')),
            ],
            onChanged: (color) {
              setState(() {
                _selectedColor = color!;
              });
            },
          ),
          ElevatedButton(onPressed: _saveNote, child: Text('Save Note')),
        ],
      ),
    );
  }
}
