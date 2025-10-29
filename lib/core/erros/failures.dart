import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sotulub_app/core/erros/network_failure.dart';

part 'failures.freezed.dart';

@freezed
class Failure<T> with _$Failure<T> {
  /// General Failures
  const factory Failure.networkFailure(NetworkFailure f) = _NetworkFailure;
  const factory Failure.platformFailure({String? message}) = PlatformFailure;
  const factory Failure.formatExceptionFailure() = FormatExceptionFailure;
  const factory Failure.unableToProcess(dynamic error) = UnableToProcess;
  const factory Failure.unexpectedError(dynamic data) = UnexpectedError;
  const factory Failure.accessTokenFailure() = AccessTokenFailure;
  const factory Failure.cacheReadFailure() = CacheReadFailure;
  const factory Failure.cacheWriteFailure() = CacheWriteFailure;
  const factory Failure.deepLinkFailure(String? message) = DeepLinkFailure;
  const factory Failure.registrationRequiredFailure(
      {required String idToken,
      required String socialType}) = RegistrationRequiredFailure;
  const factory Failure.registerCiscoSdkFailure() = RegisterCiscoSdkFailure;
  const factory Failure.associateUserCiscoSdkFailure() =
      AssociateUserCiscoSdkFailure;
  const factory Failure.webSocketFailure(String message) = WebSocketFailure;
}
