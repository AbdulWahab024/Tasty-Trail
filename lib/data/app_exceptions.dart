
class AppException implements Exception{
  final _message;
  final _prefix;

  AppException([this._message, this._prefix]);
}

class FetchDataException extends AppException{
  FetchDataException([String? message]) : super(message, "Error during Communication");
}

// if any route or url does not exist on server the below exception will be used
class BadRequestException extends AppException{
  BadRequestException([String? message]) : super(message, "Invalid Request");
}

class UnauthorizedException extends AppException{
  UnauthorizedException([String? message]) : super(message, "Unauthorized request");
}