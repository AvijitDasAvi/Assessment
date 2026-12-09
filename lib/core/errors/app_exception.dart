enum AppExceptionType { network, server, unknown }

class AppException implements Exception {
  const AppException(this.type);

  final AppExceptionType type;

  @override
  String toString() => 'AppException(${type.name})';
}
