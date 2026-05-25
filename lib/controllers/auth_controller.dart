import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../presentation/auth/login_page.dart';
import '../presentation/main_wrapper/main_wrapper_page.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Rx<User?> firebaseUser = Rx<User?>(null);

  bool _isInitialized = false;

  @override
  void onInit() {
    firebaseUser.bindStream(_auth.authStateChanges());

    ever(firebaseUser, _setInitialScreen);

    super.onInit();
  }

  void _setInitialScreen(User? user) {
    if (!_isInitialized) {
      _isInitialized = true;
      return;
    }

    if (user == null) {
      Get.offAll(() => LoginPage());
    } else {
      Get.offAll(() => const MainWrapperPage());
    }
  }

  // REGISTER
  Future<void> register({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      Get.snackbar('Success', 'Register berhasil');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  // LOGIN
  Future<void> login({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      Get.snackbar('Success', 'Login berhasil');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  // LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
  }
}
