// services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Stream of auth changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Create initial user documents
  Future<void> _createInitialUserDocuments(String userId) async {
    // Create empty user document
    await _firestore.collection('users').doc(userId).set({
      'createdAt': FieldValue.serverTimestamp(),
      'lastActive': FieldValue.serverTimestamp(),
      'totalWords': 0,
      'masteredWords': 0,
      'profile': false, // Initialize profile as false
    });

    // Create empty word activity document
    await _firestore.collection('user_word_activity').doc(userId).set({
      'createdAt': FieldValue.serverTimestamp(),
      'lastUpdated': FieldValue.serverTimestamp(),
      'words': {},
    });
  }

  // Check if user profile is complete
  Future<bool> isProfileComplete(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      return doc.exists && (doc.data()?['profile'] ?? false);
    } catch (e) {
      return false;
    }
  }

  // Sign in with email and password
  Future<UserCredential> signInWithEmailPassword(
    String email,
    String password,
  ) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Check if profile is complete
      final isComplete = await isProfileComplete(userCredential.user!.uid);
      if (!isComplete) {
        // Set profile to false if not complete
        await _firestore
            .collection('users')
            .doc(userCredential.user!.uid)
            .update({'profile': false});
      }

      return userCredential;
    } catch (e) {
      throw Exception('Failed to sign in with email and password: $e');
    }
  }

  // Register with email and password
  Future<UserCredential> registerWithEmailPassword(
    String email,
    String password,
  ) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Create initial documents for new user
      await _createInitialUserDocuments(userCredential.user!.uid);

      return userCredential;
    } catch (e) {
      throw Exception('Failed to register with email and password: $e');
    }
  }

  // Sign in with Google
  Future<UserCredential> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) throw Exception('Google sign in aborted');

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);

      // Check if this is a new user
      final userDoc =
          await _firestore
              .collection('users')
              .doc(userCredential.user!.uid)
              .get();
      if (!userDoc.exists) {
        // Create initial documents for new Google sign-in user
        await _createInitialUserDocuments(userCredential.user!.uid);
      } else {
        // Check if profile is complete
        final isComplete = await isProfileComplete(userCredential.user!.uid);
        if (!isComplete) {
          // Set profile to false if not complete
          await _firestore
              .collection('users')
              .doc(userCredential.user!.uid)
              .update({'profile': false});
        }
      }

      return userCredential;
    } catch (e) {
      throw Exception('Failed to sign in with Google: $e');
    }
  }

  // Sign in with Apple
  Future<UserCredential> signInWithApple() async {
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      // Create an OAuthCredential from the credential
      final oauthCredential = OAuthProvider('apple.com').credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      // Sign in with the credential
      final userCredential = await _auth.signInWithCredential(oauthCredential);

      // If this is a new user, update their display name if provided
      if (appleCredential.givenName != null &&
          appleCredential.familyName != null) {
        final displayName =
            '${appleCredential.givenName} ${appleCredential.familyName}';
        await userCredential.user?.updateDisplayName(displayName);
      }

      // Check if this is a new user
      final userDoc =
          await _firestore
              .collection('users')
              .doc(userCredential.user!.uid)
              .get();
      if (!userDoc.exists) {
        // Create initial documents for new Apple sign-in user
        await _createInitialUserDocuments(userCredential.user!.uid);
      } else {
        // Check if profile is complete
        final isComplete = await isProfileComplete(userCredential.user!.uid);
        if (!isComplete) {
          // Set profile to false if not complete
          await _firestore
              .collection('users')
              .doc(userCredential.user!.uid)
              .update({'profile': false});
        }
      }

      return userCredential;
    } catch (e) {
      throw Exception('Failed to sign in with Apple: $e');
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw Exception('Failed to send password reset email: $e');
    }
  }
}
