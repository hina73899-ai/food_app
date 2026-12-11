// ignore_for_file: use_build_context_synchronously

import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:local_auth/local_auth.dart';

class LogInViewModels extends ChangeNotifier {
  // Text Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final LocalAuthentication _localAuth = LocalAuthentication();

  // Loading State
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Firebase Instance
  FirebaseAuth get _auth => FirebaseAuth.instance;

  // Login Function jo Firebase se connect karega
  Future<void> loginUser(BuildContext context, VoidCallback onSuccess) async {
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

      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      onSuccess();
    } on FirebaseAuthException catch (e) {
      _showError(context, _firebaseMessage(e));
    } catch (error, stackTrace) {
      _showError(context, 'Login failed. Please try again.');
      debugPrint('Login error: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signUp(
    BuildContext context,
    VoidCallback onSuccess,
  ) async {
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
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      onSuccess();
    } on FirebaseAuthException catch (error) {
      _showError(context, _firebaseMessage(error));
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
      await _auth.sendPasswordResetEmail(email: email);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset email sent')),
        );
      }
    } on FirebaseAuthException catch (error) {
      _showError(context, _firebaseMessage(error));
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
    try {
      _isLoading = true;
      notifyListeners();

      // 1. Singleton instance access karein aur initialize karein
      final googleSignIn = GoogleSignIn.instance;
      await googleSignIn.initialize();

      // 2. naya authenticate() method call karein
      final GoogleSignInAccount googleUser = await googleSignIn.authenticate();

      // 3. Auth details get karein
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // 4. Firebase credentials create karein
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // 5. Firebase mein sign in karein
      await _auth.signInWithCredential(credential);

      _isLoading = false;
      notifyListeners();

      onSuccess();
    } catch (e) {
      _isLoading = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Google Login Failed: ${e.toString()}')),
      );
      debugPrint(e.toString());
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
      bool canCheckBiometrics = await _localAuth.canCheckBiometrics;
      bool isSupported = await _localAuth.isDeviceSupported();

      if (!canCheckBiometrics && !isSupported) {
        _isLoading = false;
        notifyListeners();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Biometrics not supported on this device'),
          ),
        );
        return;
      }

      // 2. Phone ka fingerprint popup open karein
      bool didAuthenticate = await _localAuth.authenticate(
        localizedReason:
            'Please authenticate with your fingerprint to continue',
      );

      _isLoading = false;
      notifyListeners();

      // 3. Agar fingerprint match ho jaye
      if (didAuthenticate) {
        onSuccess(); // Success callback (Next screen par jane ke liye)
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Fingerprint authentication failed')),
        );
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
    }
  }

  void _showError(BuildContext context, String message) {
    _errorMessage = message;
    notifyListeners();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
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
