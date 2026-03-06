# News App 📰

A modern, high-performance News Application built with Flutter that provides real-time updates from around the globe. This project showcases professional mobile development practices, efficient state management, and seamless local data persistence.

## 🚀 Features

- **Real-time News:** Fetches the latest top headlines and trending news using a professional News API.
- **Advanced Search:** Quick and intuitive search functionality to find articles by keywords.
- **Personalized Favorites:** Save your favorite articles locally to read them later, even without an Internet connection.
- **Seamless Navigation:** Structured routing and a clean UI for an optimal reading experience.
- **Theming:** A well-defined design system with consistent colors and typography.

## 🛠 Tech Stack & Tools

- **[Flutter](https://flutter.dev/):** The core framework for building high-quality cross-platform apps.
- **[Dio](https://pub.dev/packages/dio):** A powerful HTTP client for Dart, used for making API requests with easy handling of headers and query parameters.
- **[Flutter BLoC (Cubit)](https://pub.dev/packages/flutter_bloc):** Used for lightweight and predictable state management throughout the app (Home, Search, and Favorites).
- **[Hive](https://pub.dev/packages/hive):** A lightweight and blazing-fast key-value database written in pure Dart, used to store user favorites locally.
- **[Cached Network Image](https://pub.dev/packages/cached_network_image):** For efficient image loading and caching, improving performance and reducing data usage.
- **[Carousel Slider](https://pub.dev/packages/carousel_slider):** Enhances the UI with modern, interactive sliders for top news.

## 📐 Architecture

The project follows a **Feature-based Clean Architecture** to ensure scalability and maintainability:

- **Core:** Contains shared utilities, models, services (like API and Local DB), and global state (Favorite BLoC).
- **Features:** Each feature (Home, Search, Favorites) is encapsulated with its own Cubit, data models, services, and UI components.
- **Models:** Strong typing using generated classes (Hive segments) for data integrity.

## 💡 What I Learned

During the development of this project, I gained deep insights into:

- **Professional API Integration:** Mastering `Dio` for complex requests, interceptors, and error handling.
- **NoSQL Local Storage:** Implementing `Hive` adapters and TypeAdapters for complex objects like `Article`.
- **State Management Excellence:** Using `Cubit` to separate business logic from UI, making the code testable and organized.
- **Clean Code Principles:** Modularizing the app into "Features" and "Core" to manage a growing codebase effectively.
- **Performance Optimization:** Leveraging caching mechanisms for both data (local DB) and media (images).

## 🏁 Getting Started

1.  **Clone the repository:**
    ```bash
    git clone [repository-url]
    ```
2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Setup API Key:**
    Navigate to `lib/core/utils/app_constants.dart` and add your [News API](https://newsapi.org/) key.
4.  **Run the app:**
    ```bash
    flutter run
    ```
