# TMDB Flutter Task

A production-quality Flutter application that integrates with The Movie Database (TMDB). Built with Clean Architecture, BLoC, and Hive for local persistence.

## Getting Started

### Prerequisites
- Flutter SDK (>= 3.0.0)
- TMDB API Key (Get it from [TMDB Settings](https://www.themoviedb.org/settings/api))

### Setup
1. Clone the repository:
   ```bash
   git clone git@github.com:AbdelrahmanNazeh74/TMDB.git
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. **Important:** Add your TMDB API Key in `lib/core/secrets/api_config.dart`:
   ```dart
   static const String apiKey = 'YOUR_API_KEY_HERE';
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## Architecture Overview

The project follows **Clean Architecture** principles to ensure maintainability, testability, and scalability.

### Layers:
- **Domain Layer**: Contains Entities, Repositories (abstract), and Use Cases. This is the core business logic.
- **Data Layer**: Contains Models (JSON mapping), Repositories (implementations), and Data Sources (Remote and Local).
- **Presentation Layer**: Contains BLoC/Cubit for state management, Pages, and Widgets.

### Key Decisions:
- **State Management**: `flutter_bloc` was chosen for its clear separation of events and states, making it ideal for complex UI logic like pagination and optimistic UI updates.
- **Dependency Injection**: `get_it` is used for service location, allowing easy access to repositories and data sources without manual passing.
- **Local Storage**: `Hive` was selected for Favorites persistence because it's lightweight, fast (NoSQL), and works well with Flutter.
- **Networking**: `Dio` is used with a custom Interceptor to automatically attach the API Key to every request.
- **Navigation**: `go_router` provides a declarative way to handle deep linking and persistent bottom navigation bars.

## Security
- **API Key Handling**: The API key is stored in a dedicated `ApiConfig` class. For real production apps, this should be injected via environment variables (e.g., `--dart-define`) or a secure vault.
- **Secrets Management**: `api_config.dart` is added to `.gitignore` to prevent sensitive keys from being leaked in public repositories (ensure you follow the setup steps).

## Performance & UX
- **Pagination**: Implemented "infinite scroll" that prefetches data when the user is 90% down the list.
- **Image Caching**: Used `cached_network_image` to avoid redundant network requests and provide a smooth scrolling experience.
- **Shimmer Effects**: Added `shimmer` loaders to improve perceived performance during initial loads.
- **Error Handling**: Graceful error handling with retry buttons for network failures.
