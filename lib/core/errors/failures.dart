/// Sealed class hierarchy cho errors — không dùng Exception raw
sealed class Failure {
  final String message;
  final String? code;
  const Failure(this.message, {this.code});

  @override
  String toString() => 'Failure(message: $message, code: $code)';
}

// Network
final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Không có kết nối mạng.']);
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure([super.message = 'Yêu cầu hết thời gian chờ.']);
}

final class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure(super.message, {super.code, this.statusCode});
}

// Auth
final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Phiên đăng nhập hết hạn.']);
}

final class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure(
      [super.message = 'Email hoặc mật khẩu không đúng.']);
}

final class EmailAlreadyExistsFailure extends Failure {
  const EmailAlreadyExistsFailure([super.message = 'Email đã được sử dụng.']);
}

// Data / Validation
final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Không tìm thấy dữ liệu.']);
}

final class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Lỗi lưu trữ cục bộ.']);
}

final class DatabaseCorruptionFailure extends Failure {
  const DatabaseCorruptionFailure(
      [super.message = 'Cơ sở dữ liệu bị lỗi.']);
}

// File
final class FileTooLargeFailure extends Failure {
  const FileTooLargeFailure([super.message = 'File vượt quá kích thước cho phép.']);
}

final class InvalidFileTypeFailure extends Failure {
  const InvalidFileTypeFailure([super.message = 'Định dạng file không hợp lệ.']);
}

final class UploadFailure extends Failure {
  const UploadFailure([super.message = 'Tải file lên thất bại.']);
}

// Permission
final class PermissionFailure extends Failure {
  const PermissionFailure([super.message = 'Không có quyền thực hiện.']);
}

// Unknown
final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Đã xảy ra lỗi không xác định.']);
}
