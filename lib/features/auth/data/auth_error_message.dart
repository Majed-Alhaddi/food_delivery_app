// Turns Firebase auth codes into short, friendly messages.
import 'package:firebase_auth/firebase_auth.dart';

String friendlyAuthMessage(FirebaseAuthException error) {
  return switch (error.code) {
    'user-not-found' => 'No account was found for that email.',
    'wrong-password' => 'That password is not correct.',
    'invalid-credential' => 'Email or password is incorrect.',
    'invalid-email' => 'Please check the email address.',
    'weak-password' => 'Please choose a stronger password.',
    'email-already-in-use' => 'An account already uses that email.',
    'too-many-requests' => 'Too many attempts. Please try again later.',
    'network-request-failed' => 'No internet connection. Please try again.',
    'operation-not-allowed' => 'Sign in is not available right now.',
    _ => 'Something went wrong. Please try again.',
  };
}
