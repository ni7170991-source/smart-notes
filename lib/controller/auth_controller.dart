import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxBool isLoading = false.obs;

  /// 🔐 Login & SignUp (Unified)
  Future<void> authenticate({
    required bool isLogin,
    String? name,
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      UserCredential userCredential;

      if (isLogin) {
        // 🔐 LOGIN
        userCredential = await _auth.signInWithEmailAndPassword(
          email: email.trim(),
          password: password.trim(),
        );
      } else {
        // 📝 SIGN UP
        userCredential = await _auth.createUserWithEmailAndPassword(
          email: email.trim(),
          password: password.trim(),
        );

        // تحديث اسم المستخدم
        await userCredential.user!.updateDisplayName(name?.trim());
      }

      // حفظ / تحديث المستخدم في Firestore
      await _saveUser(
        uid: userCredential.user!.uid,
        email: email,
        name: name,
      );

      // الانتقال بعد النجاح
      Get.offAllNamed("/HomepageScreens");

    } on FirebaseAuthException catch (e) {
      Get.snackbar("Auth Error", _handleAuthError(e));
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// 💾 Save user in Firestore
  Future<void> _saveUser({
    required String uid,
    required String email,
    String? name,
  }) async {
    await _firestore.collection("users").doc(uid).set({
      "idUser": uid,
      "email": email.trim(),
      "name": name,
      "lastLogin": Timestamp.now(),
    }, SetOptions(merge: true));
  }

  /// ⚠️ Error messages
  String _handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return "Email already in use";
      case 'weak-password':
        return "Weak password";
      case 'user-not-found':
        return "User not found";
      case 'wrong-password':
        return "Wrong password";
      default:
        return "Authentication failed";
    }
  }
}
