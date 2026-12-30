# IMS Application – Scalable Clean Architecture Guidelines

This document serves as the mandatory technical blueprint for the IMS Flutter project. All current and future developers (as well as AI coding assistants) **must** follow these principles, patterns, and folder structures strictly.

---

## 1. CLEAN ARCHITECTURE & LAYER RESPONSIBILITIES

The application follows Clean Architecture combined with Feature-First organization.

### Directory Structure Overview
```
lib/
  main.dart            # Minimal entrypoint calling bootstrap()
  app/                 # Application bootstrap, root widget, theme & routing configuration
    app.dart
    bootstrap.dart
    router/
      app_router.dart
      route_names.dart
      route_paths.dart
    theme/
      app_theme.dart
      light_theme.dart
      dark_theme.dart

  core/                # Shared cross-cutting concerns (NO feature-specific business logic)
    constants/         # ApiConstants, AppConstants, StorageKeys
    errors/            # AppException, AppFailure, ErrorMapper, ErrorHandler
    network/           # DioClient, ApiInterceptor, NetworkInfo, ApiResponse
    storage/           # LocalStorage (Hive), SecureStorage (FlutterSecureStorage)
    utils/             # DateUtils, ValidationUtils, FormatUtils
    responsive/        # ResponsiveBuilder, Breakpoints, DeviceType, AdaptiveLayout
    managers/          # ColorManager, FontManager, SpacingManager, TypographyManager, etc.
    widgets/           # Reusable UI components (AppButton, AppTextField, AppToast, etc.)

  features/            # Feature modules
    <feature_name>/
      data/
        datasources/   # Remote & Local data sources (Dio / Hive calls)
        models/        # Data Transfer Objects (DTOs), JSON serialization
        repositories/  # Repository implementations (maps DTO -> Entity)

      domain/
        entities/      # Pure Dart domain models
        repositories/  # Domain repository interface definitions
        usecases/      # Single-purpose business use cases

      presentation/
        pages/         # Flutter Screen / View widgets
        providers/     # Riverpod Notifiers & State Providers
        widgets/       # Feature-specific private widgets
```

---

## 2. LAYER RULES & DEPENDENCY DIRECTION

### Dependency Direction:
`Presentation Layer` → `Domain Layer` ← `Data Layer`

1. **Presentation Layer (`features/<feature>/presentation`):**
   - Contains pages, widgets, and Riverpod Notifiers/Providers.
   - Responsible for UI rendering and capturing user interactions.
   - **MUST NOT** directly interact with Dio, Hive, or data sources.
   - **MUST NOT** contain raw business validation or domain logic.
   - Communicates only via domain use cases or repository abstractions.

2. **Domain Layer (`features/<feature>/domain`):**
   - Contains pure Dart entities, repository contracts (abstract classes), and use cases.
   - **MUST BE PURE DART:** No dependencies on Flutter UI (`package:flutter`), Dio, Hive, or external SDKs.
   - Independent of presentation and data layers.

3. **Data Layer (`features/<feature>/data`):**
   - Implements domain repository interfaces.
   - Contains DTO models (`freezed`, `json_serializable`).
   - Interacts with remote APIs via `DioClient` and local DB via `LocalStorage`.
   - Maps DTOs to Domain Entities before returning data to domain callers.

---

## 3. RIVERPOD STATE MANAGEMENT (Riverpod 2.x/3.x)

- Root wrapper: `ProviderScope` in `lib/app/bootstrap.dart`.
- Use top-level providers in `lib/app/bootstrap.dart` for core infrastructure injection (`dioClientProvider`, `localStorageProvider`, `secureStorageProvider`, `networkInfoProvider`).
- Use `AsyncNotifier` or `FutureProvider` / `StreamProvider` for asynchronous state.
- Keep business state isolated from Flutter UI widgets. Widgets read/watch providers using `ConsumerWidget` or `ConsumerStatefulWidget`.

---

## 4. DIO & NETWORK ARCHITECTURE

- **Single Dio Instance:** All feature API requests must use `ref.watch(dioClientProvider)` or pass `DioClient`. Never construct `Dio()` inside a screen or repository directly.
- **Interceptors:** `ApiInterceptor` automatically injects `Content-Type`, `Accept`, and Bearer tokens from `SecureStorageService`.
- **Base URL:** Centralized in `lib/core/constants/api_constants.dart`.

---

## 5. CENTRALIZED ERROR HANDLING FLOW

```
DioException / SocketException
             ↓
     AppException (core/errors/app_exception.dart)
             ↓
     ErrorMapper (core/errors/error_mapper.dart)
             ↓
     AppFailure (core/errors/app_failure.dart)
             ↓
     UI Feedback / AppToast (core/widgets/app_toast.dart)
```

- Technical errors are translated into user-friendly `AppFailure` instances.
- Never display raw stack traces or raw HTTP exception messages to users.
- `AppToast.showError(...)`, `AppToast.showSuccess(...)`, `AppToast.showWarning(...)`, `AppToast.showInfo(...)` provide standardized toast alerts.

---

## 6. GOROUTER NAVIGATION & ROUTING

- All route names and paths are centralized in `lib/app/router/route_names.dart` and `lib/app/router/route_paths.dart`.
- Router configuration lives in `lib/app/router/app_router.dart` exposed via `appRouterProvider`.
- Use `context.goNamed(...)` or `context.pushNamed(...)` for type-safe routing.

---

## 7. CODE GENERATION COMMANDS

Run build runner to generate models, serialization, and freezed classes:
```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## 8. STEP-BY-STEP GUIDES

### How to Add a New Feature
1. Create folder `lib/features/<feature_name>/` with `data/`, `domain/`, and `presentation/` subdirectories.
2. Define the pure domain Entity in `domain/entities/`.
3. Define the repository contract in `domain/repositories/`.
4. Implement the Data model (DTO) in `data/models/` and remote datasource in `data/datasources/`.
5. Implement the repository contract in `data/repositories/`.
6. Create Riverpod provider(s) in `presentation/providers/`.
7. Build the screen in `presentation/pages/` using reusable widgets from `core/widgets/`.
8. Register new route names and paths in `lib/app/router/`.

### How to Add an API Endpoint
1. Add path constant in `lib/core/constants/api_constants.dart`.
2. Add network call in `features/<feature>/data/datasources/<feature>_remote_datasource.dart`.
3. Map response data to DTO/Entity in repository.

### How to Add a Reusable Widget
1. Add the component file under `lib/core/widgets/app_<widget_name>.dart`.
2. Ensure the widget accepts design system tokens from `ColorManager`, `TypographyManager`, `SpacingManager`, `RadiusManager`.
3. Add a widget unit test under `test/widget/app_<widget_name>_test.dart`.

---

## 9. STRICT "DO NOT" RULES

1. **NEVER** construct a new `Dio` instance inside individual widgets or remote data sources. Use `DioClient`.
2. **NEVER** place hardcoded hexadecimal colors or arbitrary font sizes inside UI widgets. Always use `ColorManager` and `TypographyManager`.
3. **NEVER** expose raw Dio/HTTP exceptions to presentation widgets or end-users. Map them using `ErrorMapper`.
4. **NEVER** store JWT access tokens or sensitive secrets in plain local storage (Hive). Use `SecureStorageService`.
5. **NEVER** import presentation or data layer files inside the domain layer. Domain must remain pure Dart.
6. **NEVER** use `setState` for complex global state management when Riverpod providers are established.
