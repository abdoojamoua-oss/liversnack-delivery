import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:liversnack/models/user_model.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  // Register user
  Future<UserModel?> registerUser({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String userType, // 'customer' or 'restaurant'
  }) async {
    try {
      UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      UserModel user = UserModel(
        uid: userCredential.user!.uid,
        email: email,
        fullName: fullName,
        phone: phone,
        userType: userType,
        createdAt: DateTime.now(),
        isVerified: false,
      );

      // Save user to Firestore
      await _firebaseFirestore
          .collection('users')
          .doc(user.uid)
          .set(user.toJson());

      return user;
    } on FirebaseAuthException catch (e) {
      print('Registration error: ${e.message}');
      return null;
    }
  }

  // Login user
  Future<UserModel?> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      DocumentSnapshot doc = await _firebaseFirestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      return UserModel.fromJson(doc.data() as Map<String, dynamic>);
    } on FirebaseAuthException catch (e) {
      print('Login error: ${e.message}');
      return null;
    }
  }

  // Logout user
  Future<void> logoutUser() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      print('Logout error: $e');
    }
  }

  // Get current user
  Future<UserModel?> getCurrentUser() async {
    try {
      User? firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) return null;

      DocumentSnapshot doc = await _firebaseFirestore
          .collection('users')
          .doc(firebaseUser.uid)
          .get();

      return UserModel.fromJson(doc.data() as Map<String, dynamic>);
    } catch (e) {
      print('Get current user error: $e');
      return null;
    }
  }

  // Update user profile
  Future<bool> updateUserProfile({
    required String uid,
    required String fullName,
    required String phone,
    String? address,
    double? latitude,
    double? longitude,
  }) async {
    try {
      await _firebaseFirestore.collection('users').doc(uid).update({
        'fullName': fullName,
        'phone': phone,
        'address': address,
        'latitude': latitude,
        'longitude': longitude,
      });
      return true;
    } catch (e) {
      print('Update profile error: $e');
      return false;
    }
  }

  // Reset password
  Future<bool> resetPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return true;
    } on FirebaseAuthException catch (e) {
      print('Reset password error: ${e.message}');
      return false;
    }
  }

  // Check if user is logged in
  bool isUserLoggedIn() {
    return _firebaseAuth.currentUser != null;
  }
}
