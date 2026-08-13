# 📰 News App

A Flutter News App that fetches and displays the latest news articles using a REST API.

## 📱 About the Project

This project is a Flutter application built to practice working with:

- REST APIs
- Dio
- Cubit / State Management
- Models and Repositories
- Navigation
- Localization
- Responsive UI

The application provides users with access to top headlines and allows them to search for news articles and view article details.

## ✨ Features

- 📰 Display Top Headlines
- 🔍 Search for News
- 📄 View Article Details
- 🌐 Fetch News from REST API
- 🌍 Localization support
- 🖼️ Load network images efficiently
- 🔄 Handle Loading, Success, and Error states
- 📱 Responsive UI
- 🧭 Navigation using GoRouter

## 🛠️ Technologies & Packages

### Flutter & Dart

- Flutter
- Dart

### State Management

- `flutter_bloc`

Used to manage application state using Cubit.

### Networking

- `dio`
- `pretty_dio_logger`

Used for API requests and logging network requests/responses.

### UI & Design

- `google_fonts`
- `flutter_screenutil`
- `gap`
- `cached_network_image`

### Navigation

- `go_router`

### Localization

- `easy_localization`

### Other

- `intl`

Used for date and data formatting.

## 📂 Project Structure

```text
lib/
│
├── core/
│   │
│   ├── constants/
│   │   └── constants.dart
│   │
│   ├── features/
│   │   │
│   │   ├── home_screen/
│   │   │   ├── cubit/
│   │   │   │   ├── home_cubit.dart
│   │   │   │   └── home_states.dart
│   │   │   │
│   │   │   ├── widget/
│   │   │   ├── article_details_screen.dart
│   │   │   └── home_screen.dart
│   │   │
│   │   ├── model/
│   │   │   └── top_headlines_model.dart
│   │   │
│   │   ├── repo/
│   │   │   └── home_repo.dart
│   │   │
│   │   └── search_result_screen/
│   │       ├── services/
│   │       ├── widgets/
│   │       └── search_result_screen.dart
│   │
│   ├── widgets/
│   │   └── custom_text_field.dart
│   │
│   ├── networking/
│   │   ├── api_endpoints.dart
│   │   └── api_helper.dart
│   │
│   ├── routing/
│   │
│   └── styles/
│
└── main.dart