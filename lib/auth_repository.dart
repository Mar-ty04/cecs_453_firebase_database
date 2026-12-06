import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

// global authentication state, every screen reads it through Provider
class AuthRepository extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;

  AuthRepository() {
    _user = _auth.currentUser; // firebase remembers the last login
    // listen to login and logout events and notify the UI
    _auth.authStateChanges().listen((User? user) {
      _user = user;
      notifyListeners();
    });
  }

  // private helper to turn the loading spinner on and off
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // register portion, email and password
  Future<void> signUp(String email, String password) async {
    _setLoading(true);
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } finally {
      _setLoading(false); // stop loading even if it fails
    }
  }

  // login portion, email and password
  Future<void> signIn(String email, String password) async {
    _setLoading(true);
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } finally {
      _setLoading(false);
    }
  }

  // google portion, used by both the login and the register screens
  // the first google sign in creates the account automatically
  Future<void> signInWithGoogle() async {
    _setLoading(true);
    try {
      // trigger the authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return; // user closed the account picker

      // obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      // create a new credential and sign in to firebase with it
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await _auth.signInWithCredential(credential);
    } finally {
      _setLoading(false);
    }
  }

  // forgot password portion, firebase emails a reset link
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  // sign out of firebase and of the google account
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}