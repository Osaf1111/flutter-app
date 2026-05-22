import 'package:flutter/material.dart';
import '../controllers/course_controller.dart';
import '../models/course_model.dart';
import 'add_edit_course_screen.dart';

class CourseListScreen extends StatefulWidget {
  const CourseListScreen({super.key});

  @override
  State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
  final CourseController controller = CourseController();

  @override
  void initState() {
    super.initState();
    controller.fetchCourses();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _openAddEditScreen({Course? course}) async {
    final result = await Navigator.push<Course>(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditCourseScreen(course: course),
      ),
    );

    if (result == null) {
      return;
    }

    try {
      if (course == null) {
        await controller.addCourse(result);

        if (mounted) {
          _showMessage('Course added successfully');
        }
      } else {
        await controller.updateCourse(result);

        if (mounted) {
          _showMessage('Course updated successfully');
        }
      }
    } catch (e) {
      if (mounted) {
        _showMessage(controller.errorMessage ?? 'Operation failed');
      }
    }
  }

  Future<void> _confirmDelete(Course course) async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Delete Course'),
          content: Text(
            'Are you sure you want to delete this course?\n\n${course.title}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context, true);
              },
              icon: const Icon(Icons.delete),
              label: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm == true && course.id != null) {
      try {
        await controller.deleteCourse(course.id!);

        if (mounted) {
          _showMessage('Course deleted successfully');
        }
      } catch (e) {
        if (mounted) {
          _showMessage(controller.errorMessage ?? 'Delete failed');
        }
      }
    }
  }

  Future<void> _refreshCourses() async {
    await controller.fetchCourses();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _buildBody() {
    if (controller.state == CourseState.loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (controller.state == CourseState.error) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 70,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                controller.errorMessage ?? 'Something went wrong',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: controller.fetchCourses,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
            ],
          ),
        ),
      );
    }

    if (controller.courses.isEmpty) {
      return const Center(
        child: Text('No courses found'),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshCourses,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: controller.courses.length,
        itemBuilder: (context, index) {
          final Course course = controller.courses[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  course.id?.toString() ?? 'N',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              title: Text(
                course.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'ID: ${course.id ?? 'New'}\n${course.description}',
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              isThreeLine: true,
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    _openAddEditScreen(course: course);
                  } else if (value == 'delete') {
                    _confirmDelete(course);
                  }
                },
                itemBuilder: (context) {
                  return const [
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit),
                          SizedBox(width: 8),
                          Text('Edit'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete),
                          SizedBox(width: 8),
                          Text('Delete'),
                        ],
                      ),
                    ),
                  ];
                },
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final bool isBusy =
            controller.isAdding || controller.isUpdating || controller.isDeleting;

        return Stack(
          children: [
            Scaffold(
              appBar: AppBar(
                title: const Text('Course Management'),
                centerTitle: true,
                actions: [
                  IconButton(
                    onPressed: controller.fetchCourses,
                    icon: const Icon(Icons.refresh),
                  ),
                ],
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  _openAddEditScreen();
                },
                child: const Icon(Icons.add),
              ),
              body: _buildBody(),
            ),

            if (isBusy)
              Container(
                color: Colors.black.withValues(alpha: 0.25),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
          ],
        );
      },
    );
  }
}