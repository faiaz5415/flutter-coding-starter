# Flutter Coding Starter

A small reusable Flutter starter based on my familiar feature-first folder style. Intended for practice and for assessments **only when the assessment permits pre-existing starter code**. No private Learnora data or credentials.

## Quick start

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

Use Flutter stable with Dart >= 3.8. Android and web targets are included; iOS needs macOS/Xcode. If platform regeneration is needed, run `flutter create --platforms=android,ios,web .` in this folder (review resulting changes). Default is an in-memory mock repository: create/edit/delete/search/toggle works offline and resets on restart.

### Remote example

```bash
flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE_URL=https://jsonplaceholder.typicode.com
```

JSONPlaceholder is a public fake REST service: GET works with demo data and writes are simulated, not durable. Newly created IDs may not be available to later remote requests. Switch to the assessment's actual contract. No real API is required for mock mode.

## Folder structure

```
lib/
  main.dart
  constants/           colors, sizes, text style, theme
  common_widgets/      button, text field, loading/empty/error view
  helpers/             DI (GetIt), routes, validators, UI feedback
  networks/
    endpoints.dart    base URL and paths
    dio/              configured Dio + debug-only metadata logger
    api_access.dart   generic request + parsing boundary
    exception_handler/ typed API errors
  features/tasks/
    model/            immutable typed Task
    data/             TaskApi
    repository/       repository interface, remote + mock source
    bloc/             event, state, bloc (sequential event processing)
    presentation/     list/search + edit form
test/
```

## During practice / an allowed assessment

1. Read the requirements, data shape, allowed tools, expected deliverables.
2. Replace tasks with the new feature name; mirror the existing folder structure.
3. Update endpoints.dart and define a typed model and API decoder for the actual response.
4. Create repository methods. Use real API when requested; mock only with permission.
5. Add BLoC events, immutable state and handlers. Register repository and BLoC in DI.
6. Create presentation screen using BlocProvider/BlocBuilder/BlocListener. Handle loading, empty, failed, success and refresh.
7. Wire routes. Add validation and retries. Test, format and analyze.
8. Remove the demo if not required. Explain trade-offs; commit meaningful changes.

Flow: UI -> event -> BLoC -> repository -> API access/Dio or mock -> state -> UI.

### API notes

- Request method, body, query, decoder and optional CancelToken are supplied to ApiAccess.request.
- Application success envelope varies: adapt the example check and decode to the actual server contract.
- HTTP status/timeout/connection failures map to typed ApiException; malformed payload reports INVALID_RESPONSE.
- Debug logs show method, path and status only. Never print credentials, full private response bodies, or authorization headers.
- No auth, token refresh or local persistent cache is included: add those only if the task needs them. Do not embed API secrets.
- UI disables mutation controls while pending. A serialized BLoC queue avoids local event races. Real non-idempotent mutations require server-side deduplication/reconciliation.

## Practice ideas

- Replace Task with Course, Product or User; fetch a list, add detail route and server pagination.
- Add a login form, session repository and a route guard using the given API.
- Add loading/empty/error/refresh states and verify with tests.
- Add debounced remote search with cancellation/generation guards.
- Change theme and UI from a supplied Figma or requirement.

## Verification

Run the commands above on your own machine before relying on the starter. Do not use it if the interviewer requires a blank project or prohibits prior code.
