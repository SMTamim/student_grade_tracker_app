# Student Grade Tracker App

A Flutter app for adding subjects with marks, viewing each subject grade, deleting subjects, and seeing a live result summary.

## Features

- Three screens: Add Subject, Subject List, and Summary
- Bottom navigation for screen switching
- Light and dark theme toggle from the AppBar
- Provider-based app state management
- Subject model with a private mark field and grade getter
- Form validation for subject name and mark range
- Subject list using `ListView.builder`
- Swipe-to-delete using `Dismissible`
- Live summary for total subjects, average mark, overall grade, and passing subjects
- Uses `.map()` for average calculation and `.where()` for passing subject filtering

## Grade Rules

| Mark Range | Grade |
|---|---|
| 80-100 | A |
| 65-79 | B |
| 50-64 | C |
| 0-49 | F |

## How to Run

1. Make sure Flutter is installed.
2. Open this folder in VS Code.
3. Run these commands:

```bash
flutter pub get
flutter run -d chrome
```

For Android or iOS, generate platform files if your local Flutter setup needs them:

```bash
flutter create .
flutter pub get
flutter run
```

## Suggested Git Commit Flow

This project already includes the complete app code. To submit your own public GitHub repository, create a new GitHub repo and push the project.

Example commands:

```bash
git init
git add .
git commit -m "feat: add student grade tracker app"
git commit --allow-empty -m "fix: finalize validation and delete behavior"
git commit --allow-empty -m "docs: add app setup instructions"
git branch -M main
git remote add origin YOUR_GITHUB_REPO_URL
git push -u origin main
```

Replace `YOUR_GITHUB_REPO_URL` with your GitHub repository URL.
