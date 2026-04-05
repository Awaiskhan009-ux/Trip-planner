## Architecture

This project follows a Provider-based architecture:

- **UI Layer (Screens):**
  Handles user interaction and displays data (TripFormScreen, SummaryScreen, SplashScreen)

- **State Management (Provider):**
  Uses ChangeNotifier to manage app state, handle business logic, and validations

- **Model Layer:**
  Defines data structures such as Trip and TripSegment

### Data Flow:
User Input → UI → Provider → Model → UI Update

This separation ensures clean, scalable, and maintainable code.
