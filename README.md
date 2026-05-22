# Flutter Authentication App

## Student Information

**Student Name:** Osaf Imran  
**Student ID:** SE-221055

## Project Overview

This is a complete multi-screen Flutter application developed for authentication and CRUD API integration assignments.

The first part of the project includes user registration, login authentication, form validation, session persistence, dashboard navigation, and subject detail screens.

The second part extends the existing application by integrating REST APIs using JSONPlaceholder and implementing full CRUD operations for course data.

The project follows a clean architecture style by separating UI screens, models, validators, enums, controllers, services, and reusable widgets.

---

# Assignment 1: Multi-Screen Authentication Application

## Features

- User Registration Screen
- Login Screen
- Dashboard Screen
- Subject Detail Screen
- Real-time form validation
- Email format validation
- Password validation
- Confirm password matching
- Gender dropdown using enum
- Authentication state management using enum
- Show/hide password toggle
- Remember Me functionality
- User session persistence using SharedPreferences
- Dynamic subject list
- Navigation with data passing
- Reusable custom text field widget
- Separate controller and service layer

## Password Requirements

Password must contain:

- Minimum 6 characters
- At least 1 uppercase letter
- At least 1 special character

Example valid password:

```text
Test@123
```

---

# Assignment 2: CRUD API Integration

## Flutter Application Development – Extension Assignment

## Overview

This assignment is an extension of the previously completed Flutter multi-screen authentication application. The existing application already includes authentication, form validation, UI structure, navigation, dashboard, and subject detail screens.

In this extension, REST API integration has been implemented using JSONPlaceholder API. The application now supports complete CRUD operations for course data.

## API Used

JSONPlaceholder API

## API Endpoint

```text
https://jsonplaceholder.typicode.com/posts
```

## Documentation Followed

```text
https://jsonplaceholder.typicode.com/guide
```

## Branch Name

```text
feature/course-api-integration
```

## CRUD Features Implemented

- Fetch courses using GET request
- Display course ID, title, and description
- Show loading indicator while fetching data
- Handle error states properly
- Add new course using POST request
- Update existing course using PUT request
- Pre-fill existing course data in edit form
- Delete course using DELETE request
- Show confirmation dialog before deleting a course
- Remove deleted course from UI after successful response

## Architecture

The CRUD functionality follows a clean and reusable structure:

- `CourseModel` is used for course data mapping.
- `CourseService` handles all API calls.
- `CourseController` manages business logic and state.
- UI screens are kept separate from API logic.

## Files Added for Assignment 2

```text
lib/models/course_model.dart
lib/services/course_service.dart
lib/controllers/course_controller.dart
lib/screens/course_list_screen.dart
lib/screens/add_edit_course_screen.dart
```

## Files Updated for Assignment 2

```text
lib/screens/dashboard_screen.dart
lib/screens/registration_screen.dart
pubspec.yaml
pubspec.lock
```

## State Handling

The application handles:

- Loading state
- Success state
- Error state

## Important Note

JSONPlaceholder is a fake REST API. POST, PUT, and DELETE requests return successful responses, but changes are not permanently stored on the server.

## Screenshots

Screenshots are added in the `screenshots` folder.

Included screenshots:

- Dashboard Course Management
- Courses List
- Add Course
- Successfully Add New Course
- Edit Course
- Course Update Success
- Delete Course Confirmation
- Course Delete Success

---

## How to Run Project

Run the following commands:

```bash
flutter pub get
flutter run
```

## GitHub Branch

Assignment 2 work is completed in the following branch:

```text
feature/course-api-integration
```