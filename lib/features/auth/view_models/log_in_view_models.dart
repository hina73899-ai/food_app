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

  // Firebase Instance
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Login Function jo Firebase se connect karega
  Future<void> loginUser(BuildContext context, VoidCallback onSuccess) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Firebase sign-in method
      await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      _isLoading = false;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter your correct detail")),
      );

      // Agar login successful ho jaye toh next screen par jao
      onSuccess();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("sucessful login")));
    } on FirebaseAuthException catch (e) {
      _isLoading = false;
      notifyListeners();

      String errorMessage = "Login failed. Please try again.";

      if (e.code == 'user-not-found' || e.code == 'invalid-credential') {
        errorMessage = "Incorrect email or password.";
      } else if (e.code == 'wrong-password') {
        errorMessage = "Wrong password entered.";
      } else if (e.code == 'invalid-email') {
        errorMessage = "The email address is badly formatted.";
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(errorMessage)));
      debugPrint(errorMessage);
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

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
