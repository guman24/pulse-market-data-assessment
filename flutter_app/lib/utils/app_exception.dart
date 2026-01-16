abstract class AppException implements Exception {
  final String message;
  AppException(this.message);
}

class AuthException extends AppException {
  AuthException(super.message);
}

class ServerException extends AppException {
  ServerException(super.message);
}

class DataException extends AppException {
  DataException(super.message);
}
