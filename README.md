# Student Management App (Flutter)

## Overview

The **Student Management App** is a simple Flutter application that allows users to manage student records without using a database. The app demonstrates core Flutter concepts such as UI design, state management, form validation, and dynamic list updates.

Student information is stored in an **in-memory list**, meaning the data exists only while the application is running.

This project was developed as part of a **Flutter technical assignment**.

---

## Features

* Add new student records using a form
* Input validation for required fields
* Display students in a card-based list view
* Delete student records
* Edit student details (optional feature)
* Clean and responsive UI
* In-memory data storage (no database)

---

## Student Information Fields

The application collects the following student details:

* First Name
* Middle Name (optional)
* Last Name
* Age
* Blood Group
* Address
* Email Address
* Phone Number

---

## Application Screens

### Home Screen

Displays all added students in a **card layout** with:

* Student initials avatar
* Student name
* Age
* Phone number
* Edit option
* Delete option

A floating **Add Student** button allows users to create new entries.

### Add Student Screen

Provides a form where users can input student details. The form includes validation to ensure required fields are filled correctly.

---

## Project Structure

```
lib
│
├── core
│   └── app_theme.dart
│
├── models
│   └── student.dart
│
├── providers
│   └── student_provider.dart
│
├── screens
│   ├── home_screen.dart
│   └── add_student_screen.dart
│
├── widgets
│   └── student_card.dart
│
└── main.dart
```

### Explanation

**models/**
Contains data models used in the application.

**providers/**
Manages application state and student list logic.

**screens/**
Contains UI screens such as the home page and the add student form.

**widgets/**
Reusable UI components used across screens.

**core/**
Contains global configuration such as application themes.

---

## State Management

The application uses **Provider** for state management.
The `StudentProvider` maintains the list of students and handles operations such as:

* Adding a student
* Updating a student
* Deleting a student

---

## Technologies Used

* Flutter
* Dart
* Provider (State Management)
* Material UI Components

---

## Running the Project

1. Clone the repository

```
git clone https://github.com/sri73nithi/student-management-flutter.git
```

2. Navigate to the project directory

```
cd student_management
```

3. Install dependencies

```
flutter pub get
```

4. Run the application

```
flutter run
```

---

## Limitations

* Data is stored only in memory
* Student records will reset when the application restarts
* No backend or database integration

---

## Future Improvements

* Add persistent storage (SQLite / Firebase)
* Search functionality
* Student profile view
* Sorting and filtering options
* Improved UI animations

---

## Author

**Srinithi Santhoshkumar**

Flutter Developer Candidate
