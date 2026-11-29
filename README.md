# 🛍️ Laza E-Commerce App

A modern, scalable Flutter E-Commerce application built using **Feature-First Architecture** and **Clean Layer Separation**, powered by **Bloc/Cubit** for state management and **Dio** for RESTful API integration.

---

## ✨ Key Features

- **🔐 User Authentication:** Secure login flow (`POST /auth/login`) with form validation, token retrieval, and reactive UI feedback using `BlocConsumer`.
- **🏠 Dynamic Home & Category Filtering:** Fetches real-time products and categories from FakeStoreAPI with smooth category chip filtering via `HomeCubit`.
- **🔍 Instant Search with Debounce & Advanced Filtering:** Real-time product search powered by `SearchBloc` and `RxDart` (`500ms` debounce) alongside a `BottomSheet` filter for maximum price range and sorting (Lowest Price, Highest Price, Top Rated).
- **🛒 Interactive Shopping Cart:** Full cart management (add, remove, increment/decrement quantities, and live total calculation) implemented with event-driven `CartBloc` and immutable state updates.
- **📱 Smooth Product Details:** Detailed product view featuring `Hero` image animations, ratings, descriptions, and direct cart integration.

---

## 🏗️ Architecture & Folder Structure

The project follows a **Feature-First Architecture** with strict **Separation of Concerns** (`Data`, `Manager/Logic`, and `Presentation` layers) to ensure scalability, testability, and maintainability:

```text
lib/
├── core/
│   ├── constants/       # API endpoints & base URLs
│   ├── di/              # Dependency Injection setup (GetIt)
│   ├── error/           # Custom Failure models & DioException mapping
│   └── network/         # DioHelper wrapper & LogInterceptors
│
├── features/
│   ├── auth/            # Login feature (Data & Presentation)
│   ├── cart/            # Cart feature (Models, CartBloc, CartScreen)
│   ├── home/            # Products, Categories, HomeCubit & Details
│   └── search/          # Instant SearchBloc (Debounce) & Filter BottomSheet
│
└── main.dart            # App entry point & MultiBlocProvider setup
```

---

## 🛠️ Tech Stack & Packages

| Category | Technology / Package | Purpose |
| :--- | :--- | :--- |
| **Framework** | Flutter & Dart | Cross-platform UI development |
| **State Management** | `flutter_bloc` | Predictable state management (`Cubit` & `Bloc`) |
| **Networking** | `dio` | HTTP client with `BaseOptions` & `LogInterceptor` |
| **Functional Error Handling** | `dartz` | Type-safe error handling using `Either<Failure, T>` |
| **Dependency Injection** | `get_it` | Service locator for decoupling object creation |
| **Value Equality** | `equatable` | Optimizing widget rebuilds & immutable state comparisons |
| **Reactive Programming** | `rxdart` | Implementing `debounceTime` for search event transformers |

---

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   ```
2. **Navigate to the project directory:**
   ```bash
   cd laza_app
   ```
3. **Install dependencies:**
   ```bash
   flutter pub get
   ```
4. **Run the application:**
   ```bash
   flutter run
   ```

---

## 📸 Screenshots

> *Add your app screenshots here (e.g., Login Screen, Home Screen, Search & Filter, Shopping Cart).*

---

## 👨‍💻 Author

**Ramzi** — Junior Flutter Developer  
- GitHub: [Ramzy_hallalk](https://github.com)
