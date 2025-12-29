# Flutter Todo App

A beautiful and functional Todo application built with Flutter, designed to help you organize your daily tasks efficiently.

## Features

-   **Task Management**: Easily add, edit, and remove tasks.
-   **Prioritization**: Assign importance levels (Low, Medium, High) to tasks. Visual indicators help you focus on what matters most.
-   **Task Details**: Add detailed descriptions to your tasks.
-   **Progress Tracking**: Mark tasks as done/undone with a simple checkbox.
-   **Sorting**: Sort your tasks alphabetically (Ascending/Descending) to keep your list organized.
-   **Interactive UI**:
    -   **Material 3 Design**: Uses modern color schemes and UI components.
    -   **Animated List**: Smooth transitions when adding or removing tasks.
    -   **Empty State**: A friendly empty state when you have no tasks.
    -   **Undo Action**: Accidentally deleted a task? Undo the deletion immediately via the SnackBar.

## detailed Features

- **Dynamic Color Coding**: Tasks are color-coded based on their importance level.
    -   Low: Secondary Container Color.
    -   Medium: Error Container (Green tint).
    -   High: Error Container (Standard).
- **Expandable Details**: Tap on a task row (not the checkbox) to view full details.

## Getting Started

### Prerequisites

-   [Flutter SDK](https://flutter.dev/docs/get-started/install) installed.
-   An IDE (VS Code, Android Studio, or IntelliJ) with Flutter plugins.

### Installation

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/yourusername/todo.git
    cd todo
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the app**:
    ```bash
    flutter run
    ```

## Project Structure

-   `lib/`
    -   `main.dart`: Entry point of the application.
    -   `controllers/`: Contains `TaskController` for state management (Add, Edit, Remove, Toggle, Sort).
    -   `models/`: Data models (e.g., `Task` class).
    -   `screens/`: Application screens (e.g., `TasksScreen`).
    -   `widgets/`: Reusable UI components:
        -   `tasks/`: Task-specific widgets (`TasksList`, `TasksItem`, `TaskForm`, `EmptyList`).

## Technologies Used

-   **Flutter**: UI Toolkit.
-   **Dart**: Programming Language.
-   **State Management**: `ChangeNotifier` / `AnimatedBuilder` for simple and efficient state management.

## Screenshots

<div style="display: flex; overflow-x: auto; gap: 18px;">
    <img src="assets/images/1.png" width="30%" />
    <img src="assets/images/2.png" width="30%" />
    <img src="assets/images/3.png" width="30%" />
    <img src="assets/images/4.png" width="30%" />
</div>