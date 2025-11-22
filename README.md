# Meals App

This Flutter project is a "Meals App" designed to help users discover, explore, and manage their favorite recipes. It was developed as part of a **Udemy course** to teach Flutter development concepts.

## Features

The application provides the following core functionalities:

*   **Browse Meals:** Explore a diverse list of meals.
*   **Meal Details:** View detailed information for each meal, including ingredients and steps.
*   **Favorite Meals:** Mark meals as favorites for quick access.
*   **Filtering Options:** Filter meals based on various dietary preferences (e.g., Gluten-free, Lactose-free, Vegan, Vegetarian).
*   **Search Functionality:** Find specific meals using a search delegate.
*   **Local Persistence:** (Newly added) Favorites and filter settings are persisted locally on the device, so they are remembered across app launches.

## Technologies Used

*   **Flutter:** The UI toolkit for building natively compiled applications for mobile, web, and desktop from a single codebase.
*   **`flutter_riverpod`:** A reactive caching and data-binding framework for Flutter, used for state management.
*   **`shared_preferences`:** (Newly added) Used for lightweight data persistence to store user preferences and favorites locally.

## Project Structure

The project follows a standard Flutter application structure:

*   `lib/main.dart`: The entry point of the application.
*   `lib/screens/`: Contains the different screens of the application (e.g., `TabsScreen`, `CategoriesScreen`, `MealsScreen`, `MealDetails`).
*   `lib/widgets/`: Contains reusable UI widgets used across the application.
*   `lib/models/`: Contains the data models (e.g., `Meal`, `Category`).
*   `lib/providers/`: Contains the Riverpod providers for state management (meals, favorites, filters).
*   `lib/data/`: Contains the initial dummy data used by the application.

## Building and Running

### Prerequisites

*   Flutter SDK
*   An editor with the Flutter plugin (e.g., VS Code, Android Studio)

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