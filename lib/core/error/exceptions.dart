abstract class ServerException implements Exception {
  final String message;
  const ServerException(this.message);
}

class BadRequestException extends ServerException {
  const BadRequestException(String message) : super(message);
}

class UnauthorizedException extends ServerException {
  const UnauthorizedException(String message) : super(message);
}

class NotFoundException extends ServerException {
  const NotFoundException(String message) : super(message);
}

class InternalServerErrorException extends ServerException {
  const InternalServerErrorException(String message) : super(message);
}

class UnknownException extends ServerException {
  const UnknownException(String message) : super(message);
}
