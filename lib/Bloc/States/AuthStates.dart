import 'package:tenders/models/User.dart';

abstract class AuthStates {}

class LogInInitial extends AuthStates {}

class LogInLoading extends AuthStates {}

class LogInSuccess extends AuthStates {
  final User user;
  final String token;
  LogInSuccess(this.user, this.token);
}

class LogInFailed extends AuthStates {
  String message;
  LogInFailed(this.message);
}

class LogoutLaoding extends AuthStates {
  // LogoutLaoding();
}

class LogOutSuccess extends AuthStates {
  // LogOutFailed();
}

class LogOutFailed extends AuthStates {
  // LogOutFailed();
}
