// FIREBASE IS UR BACKEND - You can swap ouuut any backend here...

import 'package:flutter_auth_app/features/auth/domain/intities/app_user.dart';
import 'package:flutter_auth_app/features/auth/domain/repos/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthRepo implements AuthRepo {
  // access to firebase
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  // DELETE
  @override
  Future<void> deleteAccount() async {
    try {
      // get current user
      final user = firebaseAuth.currentUser;

      // check if there is a logged in user
      if (user == null) throw Exception("No user logged in");

      // delete account
      await user.delete();

      // logout
      await logout();
    } catch (e) {
      throw Exception('Delete user failed: $e');
    }
  }

  // GET CURRENT USER
  @override
  Future<AppUser?> getCurrentUser() async {
    // get current logged in user from firebase
    final firebaseUser = firebaseAuth.currentUser;

    // no logged in user
    if (firebaseUser == null) return null;

    // logged in user exists
    return AppUser(uid: firebaseUser.uid, email: firebaseUser.email!);
  }

  // LOGIN: EMAIL & PASSWORD
  @override
  Future<AppUser?> loginWithEmailPassword(String email, String password) async {
    try {
      // attempt to sign in
      UserCredential userCredential = await firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      // create user
      AppUser user = AppUser(uid: userCredential.user!.uid, email: email);

      return user;

      // catch any errors
    } catch (e) {
      throw Exception('Loogin failed: $e');
    }
  }

  // LOGOUT
  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }

  // REGISTER: EMAIL & PASSWORD
  @override
  Future<AppUser?> registerWithEmailPassword(
    String name,
    String email,
    String password,
  ) async {
    try {
      // attempt to sign up
      UserCredential userCredential = await firebaseAuth
          .createUserWithEmailAndPassword( email: email, password: password);

      // create user
      AppUser appUser = AppUser(uid: userCredential.user!.uid, email: email);
      print("firebase app user $appUser");
      return appUser;
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  // RESET PASSWORD
  @override
  Future<String> sendPasswordResetEmail(String email) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);

      return "Password reset email sent! Check you inbox";
    } catch (e) {
      return "An error occured $e";
    }
  }
  
  // GOOGLE SIGN IN
  @override
  Future<AppUser?> signInWIthGoogle() async {
   try {
    //  begin intractive sign-in process
    // final GoogleSignInAccount? gUser = await GoogleSignIn()
   } catch (e) {
     
   }
  }
}
