abstract final class Endpoints {
  // Demo is offline by default. Use --dart-define=USE_MOCK=false and set API_BASE_URL.
  static const useMock = bool.fromEnvironment('USE_MOCK', defaultValue: true);
  static const baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://jsonplaceholder.typicode.com',
  );
  static const tasks = '/todos';
  static String task(int id) => '$tasks/$id';
}
