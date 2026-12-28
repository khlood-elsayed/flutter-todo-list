# To-Do List App 📝

A simple and user-friendly To-Do List application built with Flutter. It helps users organize their daily tasks, track completed tasks, and manage their to-do lists.

## ✨ Features

- **Add Tasks:** Add new tasks to your to-do list.
- **Mark as Completed:** Check tasks when they are completed.
- **Delete Tasks:** Swipe to delete unwanted tasks.
- **Task Counter:** Track the number of completed and total tasks.
- **Local Storage:** Save tasks using SharedPreferences so they remain available even after closing the app.
- **Input Validation:** Prevent adding empty tasks.

## 🛠️ Technologies Used

- Flutter
- Dart
- SharedPreferences
- JSON Serialization

## 📱 Screenshots

\<p align="center">   \<img src="screenshots/Screenshot%202026-12-28%20233046.png" width="45%" alt="To-Do List Home Screen"/>   \<img src="screenshots/Screenshot%202026-12-28%20233107.png" width="45%" alt="To-Do List Add Task"/> \</p>

## 🚀 Getting Started

1. Clone the repository:

   ```bash
   git clone YOUR_REPOSITORY_URL
   ```

2. Navigate to the project directory:

   ```bash
   cd to_do_app
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## 💾 Data Storage

The application uses SharedPreferences for local data persistence. Tasks are converted into JSON strings before being saved and restored when the application starts.

## 👩‍💻 Developer

**Khlood Elzoghpy**
