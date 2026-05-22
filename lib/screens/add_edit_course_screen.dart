import 'package:flutter/material.dart';
import '../models/course_model.dart';

class AddEditCourseScreen extends StatefulWidget {
  final Course? course;

  const AddEditCourseScreen({
    super.key,
    this.course,
  });

  @override
  State<AddEditCourseScreen> createState() => _AddEditCourseScreenState();
}

class _AddEditCourseScreenState extends State<AddEditCourseScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController descriptionController;

  bool get isEditing => widget.course != null;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.course?.title ?? '',
    );

    descriptionController = TextEditingController(
      text: widget.course?.description ?? '',
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _submitCourse() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final Course course = Course(
      id: widget.course?.id,
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      userId: widget.course?.userId ?? 1,
    );

    Navigator.pop(context, course);
  }

  String? _requiredValidator(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    if (value.trim().length < 3) {
      return '$fieldName must be at least 3 characters';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Course' : 'Add Course'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Icon(
                    isEditing ? Icons.edit_note : Icons.add_box,
                    size: 70,
                    color: Theme.of(context).primaryColor,
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Course Title',
                      hintText: 'Enter course title',
                      prefixIcon: Icon(Icons.title),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      return _requiredValidator(value, 'Course title');
                    },
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: descriptionController,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: 'Course Description',
                      hintText: 'Enter course description',
                      prefixIcon: Icon(Icons.description),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      return _requiredValidator(value, 'Course description');
                    },
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: _submitCourse,
                      icon: Icon(isEditing ? Icons.update : Icons.add),
                      label: Text(
                        isEditing ? 'Update Course' : 'Add Course',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}