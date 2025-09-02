class ResponseCode {
  static const int success = 200;
  static const int noContent = 204;
  static const int badRequest = 400;
  static const int unauthorized = 401;
  static const int forbidden = 403;
  static const int notFound = 404;
  static const int conflict = 409;
  static const int internalServerError = 500;
  static const int serviceUnavailable = 503;
  static const int unknownError = 520; // Custom code for unknown errors
  static const int invalidFormat = 422; // Unprocessable Entity
  static const int connectionTimeout = -1; // Request Timeout
  static const int cancelled = -2; // Client closed request
  static const int receiveTimeout = -3; // Request Timeout
  static const int sendTimeout = -4; // Request Timeout
  static const int cacheError = -5; // Custom code for cache errors
  static const int noInternetConnection = -6; // No internet connection
  static const int defaultError = -7; // Generic unknown error
  static const int unknown = -8; // Used for unhandled cases
  static const int unknownErrorCode = -9; // Another custom code for unknown errors
}

