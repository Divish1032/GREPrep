// services/auth_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:gre_prep/services/dio_service.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../constants/key.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final DioService _service = DioService();

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<void> _createInitialUserDocuments(String userId) async {
    await Future.wait([
      _firestore.collection('users').doc(userId).set({
        'createdAt': FieldValue.serverTimestamp(),
        'lastActive': FieldValue.serverTimestamp(),
        'isProfileCompleted': false,
      }),
      _firestore.collection('user_word_activity').doc(userId).set({'createdAt': FieldValue.serverTimestamp()}),
      _firestore.collection('user_deck_order').doc(userId).set({'createdAt': FieldValue.serverTimestamp()}),
    ]);
  }

  Future<bool> isProfileComplete(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      return doc.exists && (doc.data()?['isProfileCompleted'] ?? false);
    } catch (e) {
      return false;
    }
  }

  Future<UserCredential> signInWithEmailPassword(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);

      final isComplete = await isProfileComplete(userCredential.user!.uid);
      if (!isComplete) {
        await _firestore.collection('users').doc(userCredential.user!.uid).update({'isProfileCompleted': false});
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          throw Exception('No user found with this email address.');
        case 'wrong-password':
          throw Exception('Incorrect password. Please try again.');
        case 'invalid-email':
          throw Exception('The email address is not valid.');
        case 'user-disabled':
          throw Exception('This account has been disabled.');
        case 'too-many-requests':
          throw Exception('Too many failed attempts. Please try again later.');
        default:
          throw Exception('Failed to sign in: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred. Please try again.');
    }
  }

  Future<UserCredential> registerWithEmailPassword(String email, String password) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);

      await _createInitialUserDocuments(userCredential.user!.uid);

      return userCredential;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          throw Exception('An account already exists with this email address.');
        case 'invalid-email':
          throw Exception('The email address is not valid.');
        case 'operation-not-allowed':
          throw Exception('Email/password accounts are not enabled.');
        case 'weak-password':
          throw Exception('The password is too weak. Please use a stronger password.');
        default:
          throw Exception('Failed to create account: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred. Please try again.');
    }
  }

  Future<UserCredential> signInWithGoogle() async {
    try {
      // In google_sign_in 7.0+, initialize is required before any other method
      await _googleSignIn.initialize();

      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();
      if (googleUser == null) throw Exception('Google sign in aborted');

      // In google_sign_in 7.0+, authentication is now synchronous
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // Only idToken is available on authentication. accessToken is optional for Firebase.
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);

      final userDoc = await _firestore.collection('users').doc(userCredential.user!.uid).get();
      if (!userDoc.exists) {
        await _createInitialUserDocuments(userCredential.user!.uid);
      } else {
        final isComplete = await isProfileComplete(userCredential.user!.uid);
        if (!isComplete) {
          await _firestore.collection('users').doc(userCredential.user!.uid).update({'isProfileCompleted': false});
        }
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'account-exists-with-different-credential':
          throw Exception('An account already exists with the same email address but different sign-in credentials.');
        case 'invalid-credential':
          throw Exception('The credential is invalid or has expired.');
        case 'operation-not-allowed':
          throw Exception('Google sign-in is not enabled.');
        case 'user-disabled':
          throw Exception('This account has been disabled.');
        case 'user-not-found':
          throw Exception('No user found with this email address.');
        default:
          throw Exception('Failed to sign in with Google: ${e.message}');
      }
    } catch (e) {
      throw Exception('Failed to sign in with Google: $e');
    }
  }

  Future<UserCredential> signInWithApple() async {
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
      );

      final oauthCredential = OAuthProvider(
        'apple.com',
      ).credential(idToken: appleCredential.identityToken, accessToken: appleCredential.authorizationCode);

      final userCredential = await _auth.signInWithCredential(oauthCredential);

      if (appleCredential.givenName != null && appleCredential.familyName != null) {
        final displayName = '${appleCredential.givenName} ${appleCredential.familyName}';
        await userCredential.user?.updateDisplayName(displayName);
      }

      final userDoc = await _firestore.collection('users').doc(userCredential.user!.uid).get();
      if (!userDoc.exists) {
        await _createInitialUserDocuments(userCredential.user!.uid);
      } else {
        final isComplete = await isProfileComplete(userCredential.user!.uid);
        if (!isComplete) {
          await _firestore.collection('users').doc(userCredential.user!.uid).update({'isProfileCompleted': false});
        }
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'account-exists-with-different-credential':
          throw Exception('An account already exists with the same email address but different sign-in credentials.');
        case 'invalid-credential':
          throw Exception('The credential is invalid or has expired.');
        case 'operation-not-allowed':
          throw Exception('Apple sign-in is not enabled.');
        case 'user-disabled':
          throw Exception('This account has been disabled.');
        case 'user-not-found':
          throw Exception('No user found with this email address.');
        default:
          throw Exception('Failed to sign in with Apple: ${e.message}');
      }
    } catch (e) {
      throw Exception('Failed to sign in with Apple: $e');
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw Exception('Failed to send password reset email: $e');
    }
  }

  Future<void> deleteAccount() async {
    try {
      String token = await _auth.currentUser?.getIdToken() ?? '';
      if (token.isEmpty) {
        throw ('Invalid authorization given. Please try again');
      }

      await _service.post('$backendApiUrl/$deleteAccountApi', {}, headers: {'Authorization': 'Bearer $token'});
    } catch (e) {
      throw Exception('Failed to delete account: $e');
    }
  }
}
