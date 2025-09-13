
// Auth States
import 'package:flutter_auth_app/features/auth/domain/intities/app_user.dart';

abstract class AuthStates {}

// initial
class AuthInitial extends AuthStates {}

// loading...
class AuthLoading extends AuthStates {}

// authenticated
class Authenticated extends AuthStates {
  final AppUser user;

  Authenticated({required this.user});
}

// unauthenticated
class Unauthenticated extends AuthStates{

}

// errors...
class AuthErrors extends AuthStates {
  final String message;

  AuthErrors({required this.message});
}