import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Rxn<User> firebaseUser = Rxn<User>();
  var isLoading = true.obs;

  User? get user => firebaseUser.value;

  @override
  void onReady() {
    super.onReady();

    firebaseUser.bindStream(_auth.authStateChanges());
    firebaseUser.listen((_) {
      isLoading.value = false;
    });
  }

  Future<void> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      Get.snackbar("Login error", e.toString());
    }
  }

  Future<void> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      Get.snackbar("Register error", e.toString());
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
