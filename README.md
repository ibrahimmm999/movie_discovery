# Movie Discovery App

A Flutter application for exploring movies, searching, and managing favorites. Built as a technical study case for a Front-End Developer position.

## 🚀 How to Run

Follow these steps to run the application on your local machine:

1.  **Clone the repository**:
    ```bash
    git clone <repository-url>
    cd movie_discovery
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the app**:
    ```bash
    flutter run
    ```
    *No additional configuration, API keys, or registration required.*

## 🏗️ Architecture

The project follows a **Layered Architecture (Clean Architecture Lite)** to ensure separation of concerns, testability, and maintainability:

1.  **Data Layer**: Handles data retrieval from assets (`movies.json`) and local storage (Shared Preferences).
    *   `Datasources`: Raw data fetching.
    *   `Models`: Data parsing and mapping.
    *   `Repositories`: Implementation of domain repository interfaces.
2.  **Domain Layer**: Contains the core business logic (Plain Old Dart Objects).
    *   `Entities`: Core business objects.
    *   `Repositories`: Interfaces for data access.
    *   `Usecases`: Specific business actions (e.g., `GetMovies`, `SearchMovies`).
3.  **Presentation Layer**: UI logic and state management.
    *   `Providers`: State management using the `Provider` package.
    *   `Pages`: Full-screen widgets.
    *   `Widgets`: Reusable UI components.

## 🧠 State Management

**Provider** was chosen as the state management solution because:
- It is lightweight.
- It provides a simple way to propagate state changes using `ChangeNotifier`.
- It aligns perfectly with the project's scale while maintaining high performance.

## ⚖️ Trade-offs & Limitations

- **Local Data Source**: All data is fetched from a local JSON file. In a real-world scenario, this would be replaced by a REST API.
- **Basic Search**: Search is performed locally on the loaded list. For larger datasets, server-side search would be more efficient.
- **Images**: Using `picsum.photos` placeholders as requested. These might sometimes be slow or return random images not strictly related to the movie title.

## ⏱️ Development Time

Estimated total time: **~5 hours**
- Architecture Setup: 30 minutes
- Data Layer & Logic: 1 hour 15 minutes
- UI Development (4 Screens): 2 hours 15 minutes
- Optimization & Testing: 1 hour

## 🤖 AI Disclosure

This project was developed with the assistance of **Gemini CLI** (AI Agent) for:
- Boilerplate generation for Domain Entities and Data Models.
- Generating the README template.
- Generating the `movies.json` file.
- UI/UX enhancement (Gradients and Poster Overlays in Detail Page).
- Unit Test boilerplate generation.

---
Built with ❤️ by Ibrahim
