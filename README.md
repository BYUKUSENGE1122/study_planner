# My Study Planner

A Flutter mobile application designed to help students organize, manage, and track their study goals.

The application allows students to create study goals, specify planned study hours, mark goals as completed, delete goals, monitor their progress through live statistics, and persist all records locally using SQLite.

Developed using Dart and Flutter as a group assignment for the **Mobile App Development** course at the **University of Lay Adventists of Kigali (UNILAK)**.

---

## Features

- **Add Study Goals:** Create a study goal by entering a subject and planned study hours.
- **Separate Add Goal Screen:** Add new goals through a dedicated `AddGoalScreen` form.
- **Input Validation:**
  - Subject name cannot be empty.
  - Subject name cannot consist only of numbers.
  - Study hours must be a valid whole number greater than zero.
- **Mark Goals as Completed:** Mark a goal as done or undo its completion via checkbox or row tap.
- **Visual Completion Indicator:** Completed goals are displayed with strike-through text.
- **Delete Goals:** Remove unwanted study goals from both the UI and the local database.
- **Live Statistics:**
  - Total planned study hours.
  - Number of completed goals.
  - Number of remaining goals.
- **Empty State:** Displays a friendly message when there are no study goals.
- **Local Database Persistence (Phase 5):** All study goals, completion states, and deletions are saved permanently in a local SQLite database (`goals.db`) using `sqflite`, persisting even after the application is closed and reopened.

---

## Application Screenshots

### 1. Home Screen

Displays saved study goals and live statistics, including total planned hours, completed goals, and remaining goals.

![Home Screen](screenshots/home_screen.jpeg)

### 2. Add Goal Screen

Allows students to enter a subject name and the number of planned study hours.

![Add Goal Screen](screenshots/add_goal_screen.jpeg)

### 3. Form Validation

Validates user input to ensure that the subject is not empty or numeric-only, and that study hours are valid and greater than zero.

![Form Validation](screenshots/form_validation.jpeg)

### 4. Completed & Persisted Goals

Demonstrates completed study goals distinguished with strike-through text and retained across app restarts via SQLite.

![Completed Goals](screenshots/completed_goals.jpeg)

---

## Project Development Phases

The project is organized into five completed development phases:

| Phase | Title                | Description                                                                                                                                                                                      |
| :---- | :------------------- | :----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1** | Static Screen        | `MaterialApp`, `Scaffold`, `AppBar`, study goal cards, and floating action button.                                                                                                               |
| **2** | Working List         | `StatefulWidget`, list of goal maps, adding, completing, and deleting goals using `setState()`.                                                                                                  |
| **3** | Statistics & Cards   | Live statistics using getters, `fold()`, `where()`, and reusable `StatCard` widgets.                                                                                                             |
| **4** | Second Screen        | `AddGoalScreen`, `Navigator.push()`, `Navigator.pop()`, `TextEditingController`, and input validation.                                                                                           |
| **5** | Database Persistence | Local SQLite persistence (`goals.db`) implemented with `sqflite`, `path`, and `lib/database_helper.dart` supporting full CRUD operations (`insertGoal`, `getGoals`, `updateGoal`, `deleteGoal`). |

**Submission Status:** All five phases (Phases 1–5) have been fully implemented and tested on a physical Android device (`SO 52D`) over USB.

---

## Project Structure

```text
study_planner/
│
├── android/
│
├── ios/
│
├── lib/
│   ├── database_helper.dart
│   └── main.dart
│
├── test/
│
├── web/
│
├── screenshots/
│   ├── home_screen.jpeg
│   ├── add_goal_screen.jpeg
│   ├── form_validation.jpeg
│   └── completed_goals.jpeg
│
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md

```

---

## Main Files

- **`lib/main.dart`:** Contains the application entry point (`main()`), database initialization, home screen UI, study goal management, live statistics getters, reusable `StatCard` widget, and `AddGoalScreen` with input validation.
- **`lib/database_helper.dart`:** Encapsulates all SQLite database operations (`initDatabase`, `insertGoal`, `getGoals`, `updateGoal`, and `deleteGoal`) for `goals.db`.
- **`pubspec.yaml`:** Defines project dependencies (`sqflite` and `path`) and Flutter configuration.
- **`screenshots/`:** Contains screenshots demonstrating the application interface and functionality.

---

## Technologies Used

| Technology                      | Purpose                                                 |
| ------------------------------- | ------------------------------------------------------- |
| **Dart**                        | Main programming language                               |
| **Flutter**                     | Cross-platform mobile application development framework |
| **SQLite (`sqflite` & `path`)** | Local relational database storage (`goals.db`)          |
| **Material Design**             | User interface components                               |
| **Visual Studio Code**          | Code editor and development environment                 |
| **Android Studio / SDK**        | Android build tools and device deployment               |
| **Git & GitHub**                | Version control and source code hosting                 |

---

## How to Run the Project

### Prerequisites

Before running the application, make sure you have installed:

- Flutter SDK
- Dart SDK
- Visual Studio Code or Android Studio
- Git
- A physical Android device (with USB Debugging enabled) or an Android emulator

### 1. Clone the Repository

```bash
git clone [https://github.com/BYUKUSENGE1122/study_planner.git](https://github.com/BYUKUSENGE1122/study_planner.git)

```

### 2. Navigate to the Project Directory

```bash
cd study_planner

```

### 3. Install Dependencies

```bash
flutter pub get

```

### 4. Check Available Devices

```bash
flutter devices

```

### 5. Run the Application

```bash
flutter run

```

> **Note:** Because `sqflite` uses native mobile SQLite libraries, run the application on a connected Android device or Android emulator.

---

## Key Flutter & SQLite Concepts Demonstrated

This project demonstrates practical understanding of the following Dart, Flutter, and database concepts:

- `MaterialApp` (`debugShowCheckedModeBanner: false`) and `Scaffold`.
- `StatelessWidget` (`StatCard`) and `StatefulWidget` (`MyApp`, `AddGoalScreen`).
- Widget composition and reusable UI components.
- Managing goal records in memory alongside persistent SQLite rows (`goals.db`).
- `ListView.builder` for rendering dynamic goal lists.
- `setState()` for reactive UI updates.
- Getters with `fold()` (calculating total study hours) and `where()` (filtering completed and remaining goals).
- `TextEditingController` and `TextField` for form input and validation.
- `dispose()` for releasing text controller resources when leaving `AddGoalScreen`.
- `Navigator.push()` and `Navigator.pop()` with `async`/`await` for passing data between screens.
- Asynchronous SQLite CRUD operations (`openDatabase`, `db.insert`, `db.query`, `db.update`, `db.delete`) using `Future` and `async`/`await`.

---

## Group Information

- **Institution:** University of Lay Adventists of Kigali (UNILAK)
- **Course:** Mobile App Development (Dart & Flutter)
- **Project Title:** My Study Planner
- **Assignment Type:** Group Assignment
- **Group Number:** Group 14

### Group Members

1. `25952/2024`
2. `26710/2024`
3. `26229/2024`
4. `26734/2024`
5. `27066/2024`

---

## Project Objective

The main objective of **My Study Planner** is to help students improve their study organization by creating personal study goals, tracking planned study hours, monitoring completed tasks, and reliably storing their learning progress locally through a simple mobile application.

---

## Conclusion

Through the five incremental development phases, **My Study Planner** evolved from a static Flutter interface into a complete, stateful, data-persistent mobile application. Implementing screen navigation, input validation, live summary statistics, and SQLite storage (`sqflite`) reinforced core mobile engineering principles—including clean separation between UI state (`main.dart`) and database persistence (`database_helper.dart`)—resulting in a practical, offline-ready study tool for students.
