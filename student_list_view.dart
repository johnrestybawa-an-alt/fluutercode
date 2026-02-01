import 'package:flutter/material.dart';
import '../models/student_entity.dart';
import 'student_form_view.dart';

class StudentListView extends StatefulWidget {
  const StudentListView({super.key});

  @override
  State<StudentListView> createState() => _StudentListViewState();
}

class _StudentListViewState extends State<StudentListView> {
  final List<StudentEntity> _students = [];

  void _addStudent(StudentEntity student) {
    setState(() => _students.add(student));
  }

  void _removeStudent(String id) {
    setState(() => _students.removeWhere((s) => s.id == id));
  }

  void _updateStudent(StudentEntity updatedStudent) {
    final index = _students.indexWhere((s) => s.id == updatedStudent.id);
    setState(() => _students[index] = updatedStudent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Directory'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: _students.isEmpty
          ? const Center(
              child: Text(
                'No students yet. Click + to add one!',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo,
                      child: Text(
                        student.fullName[0].toUpperCase(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      student.fullName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(student.courseName),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentFormView(student: student),
                              ),
                            );
                            if (result != null) _updateStudent(result);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removeStudent(student.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.person_add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const StudentFormView()),
          );
          if (result != null) _addStudent(result);
        },
      ),
    );
  }
}
