import 'package:equatable/equatable.dart';

/// كل خطأ بيرجع من الـ Repository بيكون واحد من هدول.
sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class ServerFailure extends Failure {
  const ServerFailure(super.message, {this.statusCode});

  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'تأكد من اتصالك بالإنترنت']);
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'انتهت الجلسة، سجّل دخولك من جديد']);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'صار خطأ، حاول مرة ثانية']);
}
