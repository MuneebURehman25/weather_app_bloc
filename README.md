# 🌦️ Weather App (Flutter + BLoC)

A clean and modern **Weather App** built with **Flutter** for learning and practicing **BLoC architecture**, API integration, and scalable project structure.

---

## ✨ Features

* 📍 Fetch weather using **latitude & longitude**
* ⏱️ **Hourly weather forecast**
* 🌡️ Temperature, 💨 wind speed display
* 🔄 Pull-to-refresh support
* ❌ Proper error handling with retry
* ⏳ Loading states handled cleanly
* 🎨 Responsive & appealing UI
* 🧠 Clean architecture with separation of concerns

---

## 🧱 Architecture

This project follows **Clean Architecture** principles with **BLoC** for state management.

```
lib/
│
├── core/
│   ├── network/        # Dio client & API setup
│   └── theme/          # App colors & theme
│
├── data/
│   └── models/         # API response models
│
├── repositories/       # Data repositories
│
├── presentation/
│   ├── bloc/           # BLoC (events, states, bloc)
│   ├── views/          # Screens
│   └── widgets/        # Reusable UI widgets
│
└── main.dart            # App entry point
```

---

## 🔄 State Management

* **flutter_bloc** is used
* States handled:

    * `Loading`
    * `Success`
    * `Error`
* Events trigger API calls with coordinates

---

## 🌐 API & Networking

* **Dio** is used for API calls
* Repository pattern for abstraction
* Models handle JSON parsing safely

---

## 🧩 Reusable Widgets

* `WeatherCard` – Displays weather info
* `ErrorView` – Error UI with retry button

---

## 🚀 Getting Started

### Prerequisites

* Flutter SDK (latest stable)
* Android Studio / VS Code
* Emulator or real device

### Installation

```bash
flutter pub get
flutter run
```

---

## 📦 Dependencies Used

* flutter_bloc
* dio
* equatable

---

## 🧪 Learning Outcomes

This project helped in understanding:

* BLoC lifecycle & event/state flow
* Clean architecture in Flutter
* API integration with Dio
* Handling lists vs single objects in UI
* Debugging real Android build issues (NDK, Gradle)

---

## 📸 Screenshots

> *(Add screenshots here)*

---

## 📚 Resources

* [Flutter Documentation](https://docs.flutter.dev/)
* [flutter_bloc](https://pub.dev/packages/flutter_bloc)
* [Dio](https://pub.dev/packages/dio)

---

## 🙌 Acknowledgment

Built as a **learning project** to gain real-world Flutter & BLoC experience.

---

## 🧑‍💻 Author

**Muneeb U Rehman**

---

⭐ If you like this project, don’t forget to star it!
