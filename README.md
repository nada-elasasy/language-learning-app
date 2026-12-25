<div align="center">

# Toku

**A Flutter app for learning basic Japanese vocabulary by listening.**
Numbers, family members, colors, phrases, and a listening quiz.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

[![CI](https://github.com/nada-elasasy/language-learning-app/actions/workflows/ci.yml/badge.svg)](https://github.com/nada-elasasy/language-learning-app/actions/workflows/ci.yml)
[![Release APK](https://github.com/nada-elasasy/language-learning-app/actions/workflows/release.yml/badge.svg)](https://github.com/nada-elasasy/language-learning-app/actions/workflows/release.yml)

### 📥 [Download the latest APK](https://github.com/nada-elasasy/language-learning-app/releases/latest)

<br />

<img src="screenshots/home.png" width="160" alt="Home" />
<img src="screenshots/numbers.png" width="160" alt="Numbers" />
<img src="screenshots/family.png" width="160" alt="Family members" />
<img src="screenshots/colors.png" width="160" alt="Colors" />
<img src="screenshots/phrases.png" width="160" alt="Phrases" />
<img src="screenshots/quiz.png" width="160" alt="Quiz" />

</div>

## Table of contents

- [Features](#features)
- [How the quiz works](#how-the-quiz-works)
- [Tech stack](#tech-stack)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Testing](#testing)
- [Author](#author)

## Features

| | Feature | Details |
| --- | --- | --- |
| 🔢 | **Numbers** | One to ten with pictures and pronunciation. |
| 👨‍👩‍👧 | **Family members** | Common family words. |
| 🎨 | **Colors** | Basic colors with visual samples. |
| 💬 | **Phrases** | Everyday sentences with audio. |
| 🧠 | **Listening quiz** | Hear a word, pick its meaning, and see your score. |
| 📴 | **Works offline** | All images and sounds are bundled with the app. |

## How the quiz works

1. Ten words are picked at random.
2. Tap the speaker to hear the Japanese word.
3. Choose one of four English meanings.
4. The correct answer is highlighted, and the score is shown at the end.

## Tech stack

| Purpose | Tool |
| --- | --- |
| Framework | Flutter and Dart |
| Audio | audioplayers |
| Testing | flutter_test |
| CI/CD | GitHub Actions |

## Project structure

```
lib/
├── components/   # Reusable widgets
├── models/       # Data models
├── screens/      # App screens
├── theme/        # App theme
└── main.dart
```

## Getting started

```bash
git clone https://github.com/nada-elasasy/language-learning-app.git
cd language-learning-app
flutter pub get
flutter run
```

## Testing

```bash
flutter test
```

## Author

**Nada Mohamed El-Asasy**

- GitHub: [nada-elasasy](https://github.com/nada-elasasy)
- LinkedIn: [Nada Mohamed](https://www.linkedin.com/in/nada-mohammed-174917388)