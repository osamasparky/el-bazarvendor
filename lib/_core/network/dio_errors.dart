import 'package:zeina_seller/_core/_core.dart';

class DioExp implements Exception {
  final DioException exception;

  DioExp(this.exception);

  Failure toFailure(StackTrace? st) {
    final code = exception.response?.statusCode;

    return _handleError(code, exception.response?.data)
        .copyWith(stackTrace: st, error: exception.error);
  }
}

Failure _badResponseParser(Map<String, dynamic>? error) {
  final errMsg = error?['message']?.toString();

  final errors = error?['data']?['errors'] ?? error?['errors']?['message'];

  List<String> errorList;

  if (errors is List) {
    errorList = errors.map((e) => e.toString()).toList();
  } else {
    errorList = [errors.toString()];
  }
  final m = error?['data']?['message']?.toString();

  final massage = errorList.firstOrNull ?? m ?? errMsg;
  final fail = Failure(massage ?? kErrorMessage('bad response'), error: error);

  return fail;
}

Failure _handleError(int? statusCode, dynamic error) {
  Failure failure = Failure(kErrorMessage('handleError'));
  switch (statusCode) {
    case 500:
      failure = failure.copyWith(message: TR.current.server_error);
    case 501:
      failure = failure.copyWith(message: TR.current.server_error);
    case 502:
      failure = failure.copyWith(message: TR.current.server_error);
    case 503:
      failure = failure.copyWith(message: TR.current.server_error);
    case 504:
      failure = failure.copyWith(message: TR.current.server_error);
    case 505:
      failure = failure.copyWith(message: TR.current.server_error);
    case 506:
      failure = failure.copyWith(message: TR.current.server_error);
    case 507:
      failure = failure.copyWith(message: TR.current.server_error);
    case 508:
      failure = failure.copyWith(message: TR.current.server_error);
    case 509:
      failure = failure.copyWith(message: TR.current.server_error);
    case 510:
      failure = failure.copyWith(message: TR.current.server_error);
    case 511:
      failure = failure.copyWith(message: TR.current.server_error);
    case 598:
      failure = failure.copyWith(message: TR.current.server_error);
    case 599:
      failure = failure.copyWith(message: TR.current.server_error);

    default:
      failure = _badResponseParser(error);
  }

  return failure;
}
