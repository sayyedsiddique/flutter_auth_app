// Cubits are responsible for state management

import 'package:flutter_auth_app/features/auth/domain/intities/app_user.dart';
import 'package:flutter_auth_app/features/auth/domain/repos/auth_repo.dart';
import 'package:flutter_auth_app/features/auth/presentation/cubits/auth_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthStates> {
  final AuthRepo authRepo;
  AppUser? _currentUser;

  AuthCubit({required this.authRepo}) : super(AuthInitial());

  // get current user
  AppUser? get currentUser => _currentUser;

  // check if user is authenticated
  void checkAuth() async {
    // loading...
    emit(AuthLoading());

    // get current user
    final AppUser? user = await authRepo.getCurrentUser();

    if (user != null) {
      _currentUser = user;
      emit(Authenticated(user: user));
    } else {
      emit(Unauthenticated());
    }
  }

  // Login with email + password
  Future<void> login(String email, String pw) async {
    try {
      // loading...
      emit(AuthLoading());

      final user = await authRepo.loginWithEmailPassword(email, pw);

      if (user != null) {
        _currentUser = user;
        emit(Authenticated(user: user));
      } else {
        emit(Unauthenticated());
      }
    } catch (e) {
      emit(AuthErrors(message: e.toString()));
      emit(Unauthenticated());
    }
  }

  // Register with email + pw
    Future<void> register(String name, String email, String pw) async {
    try {
      // loading...
      emit(AuthLoading());

      final user = await authRepo.registerWithEmailPassword(name, email, pw);
      print("******* ******** ");
      print(user);
      if (user != null) {
        _currentUser = user;
        emit(Authenticated(user: user));
      } else {
        emit(Unauthenticated());
      }
    } catch (e) {
      emit(AuthErrors(message: e.toString()));
      emit(Unauthenticated());
    }
  }

  // Logout
  Future<void> logout() async{
    emit(AuthLoading());
    await authRepo.logout();
    emit(Unauthenticated());

  }

  // Forgot pw
  Future<String> forgotPassword(String email) async {
    try {
      final message = await authRepo.sendPasswordResetEmail(email);
      return message;
    } catch (e) {
      return e.toString();
    }
  }

  // Delete account 
  Future<void> deleteAccount() async {
    try {
    emit(AuthLoading());
    await authRepo.deleteAccount();
    emit(Unauthenticated());
    } catch (e) {
      emit(AuthErrors(message: e.toString()));
      emit(Unauthenticated());
    }
  }
}
