<div align="center">

# Toku

**A Flutter app for learning basic Japanese vocabulary by listening.**
Numbers, family members, colors, phrases, and a listening quiz.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

[![CI](https://github.com/nada-elasasy/language-learning-app/actions/workflows/ci.yml/badge.svg)](https://github.com/nada-elasasy/language-learning-app/actions/workflows/ci.yml)
[![Release APK](https://github.com/nada-elasasy/language-learning-app/actions/workflows/release.yml/badge.svg)](https://github.com/nada-elasasy/language-learning-app/actions/workflows/release.yml)

### 📥 [Download the latest APK](https://github.com/nada-elasasy/language-learning-app/releases/latest)



</div>

## Table of contents

- [Features](#features)
- [How the quiz works](#how-the-quiz-works)
- [Tech stack](#tech-stack)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Testing](#testing)
- [Author](#author)

## Preview

<div align="center">

<img src="screenshots/home.png" width="200" alt="home" />
<img src="screenshots/numbers.png" width="200" alt="numbers" />
<img src="screenshots/family.png" width="200" alt="family" />
<img src="screenshots/colors.png" width="200" alt="colors" />
<img src="screenshots/quiz.png" width="200" alt="quiz" />
<img src="screenshots/review.png" width="200" alt="review" />

</div>

## Features

| | Feature | Details |
| --- | --- | --- |
| 🇯🇵 | **Japanese script** | Kanji or kana, reading, romaji and meaning. |
| 🔊 | **Vocabulary** | Numbers, family members, colors and phrases with audio. |
| あ | **Hiragana chart** | The 46 basic characters. |
| 🧠 | **Listening quiz** | Ten random words from the whole vocabulary. |
| 🔁 | **Review** | Practise the words you got wrong. |
| 🔥 | **Progress** | Best score and daily streak. |
| 📴 | **Works offline** | Everything is stored on the device. |

## How the quiz works

1. Ten words are picked at random.
2. Tap the speaker to hear the Japanese word.
3. Choose one of four English meanings from the same category.
4. Wrong answers are saved for review until you get them right.

## Tech stack

| Purpose | Tool |
| --- | --- |
| Framework | Flutter and Dart |
| Audio | audioplayers |
| Local storage | shared_preferences |
| Testing | flutter_test |
| CI/CD | GitHub Actions |

## Project structure

```
lib/
├── components/   # Reusable widgets
├── data/         # Words and hiragana
├── logic/        # Quiz, streak and saved progress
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