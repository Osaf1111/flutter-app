import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../services/course_service.dart';

enum CourseState {
  initial,
  loading,
  success,
  error,
}

class CourseController extends ChangeNotifier {
  final CourseService _courseService = CourseService();

  List<Course> courses = [];
  CourseState state = CourseState.initial;
  String? errorMessage;

  bool isAdding = false;
  bool isUpdating = false;
  bool isDeleting = false;

  Future<void> fetchCourses() async {
    try {
      state = CourseState.loading;
      errorMessage = null;
      notifyListeners();

      courses = await _courseService.fetchCourses();

      state = CourseState.success;
      notifyListeners();
    } catch (e) {
      errorMessage = 'Unable to fetch courses. Please check your internet.';
      state = CourseState.error;
      notifyListeners();
    }
  }

  Future<void> addCourse(Course course) async {
    try {
      isAdding = true;
      errorMessage = null;
      notifyListeners();

      final Course newCourse = await _courseService.addCourse(course);

      courses.insert(0, newCourse);

      isAdding = false;
      notifyListeners();
    } catch (e) {
      isAdding = false;
      errorMessage = 'Unable to add course.';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateCourse(Course updatedCourse) async {
    try {
      isUpdating = true;
      errorMessage = null;
      notifyListeners();

      final Course apiCourse = await _courseService.updateCourse(updatedCourse);

      final int index = courses.indexWhere(
        (course) => course.id == updatedCourse.id,
      );

      if (index != -1) {
        courses[index] = apiCourse.copyWith(id: updatedCourse.id);
      }

      isUpdating = false;
      notifyListeners();
    } catch (e) {
      isUpdating = false;
      errorMessage = 'Unable to update course.';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteCourse(int id) async {
    try {
      isDeleting = true;
      errorMessage = null;
      notifyListeners();

      await _courseService.deleteCourse(id);

      courses.removeWhere((course) => course.id == id);

      isDeleting = false;
      notifyListeners();
    } catch (e) {
      isDeleting = false;
      errorMessage = 'Unable to delete course.';
      notifyListeners();
      rethrow;
    }
  }
}