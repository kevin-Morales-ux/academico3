import 'package:flutter/material.dart';

import '../../data/student_repository.dart';
import 'student_card_widget.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key, required this.repository});

  final StudentRepository repository;

  @override
  Widget build(BuildContext context) {
    final students = repository.getAll();

    return Scaffold(
      appBar: AppBar(title: const Text('Estudiantes')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: students.length,
        itemBuilder: (context, index) {
          return StudentCard(student: students[index]);
        },
      ),
    );
  }
}
