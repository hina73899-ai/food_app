import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_app/core/services/exceptions/app_exception.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRepository {
  AuthRepository({FirebaseAuth? firebaseAuth})
    : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  final FirebaseAuth _firebaseAuth;
  static const _requestTimeout = Duration(seconds: 12);

  Future<void> signIn({required String email, required String password}) async {
    await _withTimeout(
      _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      ),
    );
  }

  Future<void> signUp({required String email, required String password}) async {
    await _withTimeout(
      _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      ),
    );
  }

  Future<void> sendPasswordReset(String email) async {
    await _withTimeout(_firebaseAuth.sendPasswordResetEmail(email: email));
  }

  Future<void> signInWithGoogle() async {
    final googleSignIn = GoogleSignIn.instance;
    await _withTimeout(googleSignIn.initialize());

    final googleUser = await _withTimeout(googleSignIn.authenticate());
    final googleAuth = googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );
    await _withTimeout(_firebaseAuth.signInWithCredential(credential));
  }

  Future<T> _withTimeout<T>(Future<T> operation) async {
    try {
      return await operation.timeout(_requestTimeout);
    } on TimeoutException {
      throw const RequestTimeoutException(
        'The server is taking too long to respond. Please try again.',
      );
    }
  }
}
