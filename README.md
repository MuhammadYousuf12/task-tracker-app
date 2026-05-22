# Task Tracker App

A Flutter task management app built for interns to track assignments and monitor progress. Admins can assign tasks, review completion status and view real-time overall reports through an interactive pie chart.

---

## Features

**Admin**
- Assign tasks to all interns or specific individuals
- Edit and delete tasks with group-level control
- View combined progress reports across all interns
- Real-time intern list with individual progress tracking

**Intern**
- View assigned tasks with status and due dates
- Update task progress with percentage and notes
- Track overall completion through personal progress report

**Both**
- Role-based access with automatic routing after login
- Real-time data sync powered by Firestore streams
- Light, Dark and System Default theme support
- Responsive layout for mobile, tablet and web

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter |
| Language | Dart |
| Authentication | Firebase Auth |
| Database | Cloud Firestore |
| State Management | Provider |
| Charts | fl_chart |
| Architecture | MVVM-inspired |

---

## Project Structure

```
lib/
├── core/
│   ├── constants/        # Colors, strings, theme
│   └── utils/            # Responsive helper
├── models/               # InternModel, TaskModel
├── providers/            # AuthProvider, InternProvider, ThemeProvider
├── services/             # AuthService, FirestoreService
├── views/
│   ├── admin/            # Admin Dashboard, Intern Detail, Add Task, Admin Report
│   ├── auth/             # Login, Register, Verify Email, Complete Profile, Forgot Password
│   ├── intern/           # Intern Dashboard, Intern Report
│   └── shared/           # Task Detail, Edit Profile, Theme Settings
└── widgets/              # CustomLoader, ShimmerLoader
```

---

## Getting Started

```bash
git clone https://github.com/MuhammadYousuf12/task-tracker-app.git
cd task-tracker-app
flutter pub get
flutter run
```

> Firebase is pre-configured. To connect your own project, run `flutterfire configure` and replace `lib/firebase_options.dart`.

---

## Screenshots

| Intern Dashboard | Progress Report | Admin Dashboard |
|---|---|---|
| ![Intern Dashboard](screenshots/intern_dashboard.png) | ![Progress Report](screenshots/progress_report.png) | ![Admin Dashboard](screenshots/admin_dashboard.png) |

---

## Author

**Muhammad Yousuf Sorathia**
Flutter Developer | Karachi, Pakistan

[LinkedIn](https://linkedin.com/in/muhammadyousufsorathia) · [GitHub](https://github.com/MuhammadYousuf12)

---

*Part of an active Flutter development portfolio*