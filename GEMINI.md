## Project Overview

This project is a Flutter application called "Meals App". It allows users to browse through a list of meals, view their details, and manage a list of favorite meals. The app features filtering options to help users find meals that suit their dietary preferences.

The project is structured as a standard Flutter application with the main source code located in the `lib` directory. State management is handled using `flutter_riverpod`.

## Building and Running

### Prerequisites

- Flutter SDK
- An editor with the Flutter plugin (e.g., VS Code, Android Studio)

### Running the Application

1.  **Get dependencies:**
    ```bash
    flutter pub get
    ```

2.  **Run the app:**
    ```bash
    flutter run
    ```

The app will launch on your connected device or emulator.

## Development Conventions

### State Management

The project uses `flutter_riverpod` for state management. Providers are defined in the `lib/providers` directory and are used to manage the state of meals, favorites, and filters.

### Data

The application currently uses dummy data for meals and categories, which is located in `lib/data/dummy_data.dart`.

### Code Structure

The project follows a feature-based structure, with different screens of the application organized into the `lib/screens` directory. Widgets are located in the `lib/widgets` directory, and models in `lib/models`.

- `lib/main.dart`: The entry point of the application.
- `lib/screens/`: Contains the different screens of the application (e.g., `TabsScreen`, `CategoriesScreen`, `MealsScreen`, `MealDetails`).
- `lib/widgets/`: Contains reusable widgets used across the application.
- `lib/models/`: Contains the data models for the application (e.g., `Meal`, `Category`).
- `lib/providers/`: Contains the Riverpod providers for state management.
- `lib/data/`: Contains the dummy data used by the application.

### Search

The application implements a search functionality using `MealSearchDelegate` which allows users to search for meals.

### Filtering

The `FiltersScreen` allows users to filter meals based on different criteria such as:

- Gluten-free
- Lactose-free
- Vegan
- Vegetarian

The state of the filters is managed by the `filtersProvider`.
