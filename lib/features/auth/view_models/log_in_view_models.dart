// ignore_for_file: use_build_context_synchronously

import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_app/core/services/exceptions/app_exception.dart';
import 'package:food_app/features/auth/repositories/auth_repository.dart';
import 'package:local_auth/local_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LogInViewModels extends ChangeNotifier {
  LogInViewModels({AuthRepository? repository})
    : _repository = repository ?? AuthRepository();

  final AuthRepository _repository;

  // Text Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final LocalAuthentication _localAuth = LocalAuthentication();

  // Loading State
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool _isGoogleLoading = false;
  bool get isGoogleLoading => _isGoogleLoading;
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Login Function jo Firebase se connect karega
  Future<void> loginUser(BuildContext context, VoidCallback onSuccess) async {
    if (_isLoading) return;

    final email = emailController.text.trim();
    final password = passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      _showError(context, 'Please enter your email and password.');
      return;
    }
    if (!email.contains('@')) {
      _showError(context, 'Please enter a valid email address.');
      return;
    }

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _repository.signIn(email: email, password: password);

      if (!context.mounted) return;
      _isLoading = false;
      notifyListeners();
      onSuccess();
    } on FirebaseAuthException catch (e) {
      _showError(context, _firebaseMessage(e));
    } on RequestTimeoutException catch (error) {
      _showError(context, error.message);
    } catch (error, stackTrace) {
      _showError(context, 'Login failed. Please try again.');
      debugPrint('Login error: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signUp(BuildContext context, VoidCallback onSuccess) async {
    final email = emailController.text.trim();
    final password = passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      _showError(context, 'Please enter your email and password.');
      return;
    }
    if (!email.contains('@')) {
      _showError(context, 'Please enter a valid email address.');
      return;
    }
    if (password.length < 6) {
      _showError(context, 'Password must be at least 6 characters.');
      return;
    }

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      await _repository.signUp(email: email, password: password);
      onSuccess();
    } on FirebaseAuthException catch (error) {
      _showError(context, _firebaseMessage(error));
    } on RequestTimeoutException catch (error) {
      _showError(context, error.message);
    } catch (error, stackTrace) {
      _showError(context, 'Unable to create your account.');
      debugPrint('Sign-up error: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> sendPasswordReset(BuildContext context) async {
    final email = emailController.text.trim();
    if (!email.contains('@')) {
      _showError(context, 'Enter a valid email first.');
      return;
    }
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      await _repository.sendPasswordReset(email);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset email sent')),
        );
      }
    } on FirebaseAuthException catch (error) {
      _showError(context, _firebaseMessage(error));
    } on RequestTimeoutException catch (error) {
      _showError(context, error.message);
    } catch (error, stackTrace) {
      _showError(context, 'Unable to send reset email.');
      debugPrint('Password reset error: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signInWithGoogle(
    BuildContext context,
    VoidCallback onSuccess,
  ) async {
    if (_isGoogleLoading) return;

    try {
      _isGoogleLoading = true;
      notifyListeners();

      await _repository.signInWithGoogle();

      if (!context.mounted) return;
      _isGoogleLoading = false;
      notifyListeners();
      onSuccess();
    } on GoogleSignInException catch (error) {
      _isGoogleLoading = false;
      notifyListeners();
      if (error.code == GoogleSignInExceptionCode.canceled ||
          error.code == GoogleSignInExceptionCode.interrupted) {
        _showError(context, 'Google sign-in was canceled.');
      } else if (error.code ==
          GoogleSignInExceptionCode.clientConfigurationError) {
        _showError(context, 'Google sign-in is not configured for this app.');
      } else if (error.code == GoogleSignInExceptionCode.uiUnavailable) {
        _showError(context, 'Google sign-in is unavailable right now.');
      } else {
        _showError(context, 'Google sign-in failed. Please try again.');
      }
    } on FirebaseAuthException catch (error) {
      _isGoogleLoading = false;
      notifyListeners();
      _showError(context, _firebaseMessage(error));
    } on RequestTimeoutException catch (error) {
      _isGoogleLoading = false;
      notifyListeners();
      _showError(context, error.message);
    } catch (e, stackTrace) {
      _isGoogleLoading = false;
      notifyListeners();
      _showError(context, 'Google login failed. Please try again.');
      debugPrint('Google login error: $e');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      if (_isGoogleLoading) {
        _isGoogleLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> authenticateUser(
    BuildContext context,
    VoidCallback onSuccess,
  ) async {
    try {
      _isLoading = true;
      notifyListeners();

      // 1. Check karein ke device par biometric available hai ya nahi
      final isSupported = await _localAuth.isDeviceSupported();
      final availableBiometrics = await _localAuth.getAvailableBiometrics();

      if (!isSupported || availableBiometrics.isEmpty) {
        _isLoading = false;
        notifyListeners();
        _showError(
          context,
          'Fingerprint is not available or set up on this device. '
          'Please continue with email and password.',
        );
        return;
      }

      // 2. Phone ka fingerprint popup open karein
      final didAuthenticate = await _localAuth.authenticate(
        localizedReason: 'Place your finger on the sensor to continue',
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );

      _isLoading = false;
      notifyListeners();

      // 3. Agar fingerprint match ho jaye
      if (didAuthenticate) {
        onSuccess(); // Success callback (Next screen par jane ke liye)
      } else {
        _showError(context, 'Fingerprint not recognized. Please try again.');
      }
    } catch (_) {
      _isLoading = false;
      notifyListeners();
      _showError(
        context,
        'Unable to use fingerprint right now. '
        'Please try again or use email and password.',
      );
    }
  }

  Future<bool> hasBiometricSupport() async {
    try {
      final isSupported = await _localAuth.isDeviceSupported();
      final availableBiometrics = await _localAuth.getAvailableBiometrics();
      return isSupported && availableBiometrics.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  void _showError(BuildContext context, String message) {
    _errorMessage = message;
    notifyListeners();
    if (context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
        );
    }
  }

  String _firebaseMessage(FirebaseAuthException error) {
    switch (error.code) {
      case 'user-not-found':
      case 'invalid-credential':
      case 'wrong-password':
        return 'Incorrect email or password.';
      case 'invalid-email':
        return 'The email address is badly formatted.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'weak-password':
        return 'Password is too weak.';
      case 'network-request-failed':
        return 'No internet connection. Please try again.';
      default:
        return error.message ?? 'Authentication failed. Please try again.';
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
