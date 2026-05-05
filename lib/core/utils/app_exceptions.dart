// import 'package:firebase_auth/firebase_auth.dart';

// class AppExceptions {
//   static String firebaseAuthMessage(Object error) {
//     if (error is FirebaseAuthException) {
//       switch (error.code) {
//         case 'user-not-found':
//           return 'No account found with this email.';

//         case 'wrong-password':
//           return 'Wrong password. Please try again.';

//         case 'invalid-credential':
//           return 'Email or password is incorrect.';

//         case 'email-already-in-use':
//           return 'This email is already registered. Please login.';

//         case 'invalid-email':
//           return 'Please enter a valid email address.';

//         case 'weak-password':
//           return 'Password is too weak. Use at least 6 characters.';

//         case 'network-request-failed':
//           return 'No internet connection. Please check your network.';

//         case 'too-many-requests':
//           return 'Too many attempts. Please try again later.';

//         default:
//           return error.message ?? 'Something went wrong. Please try again.';
//       }
//     }

//     return 'Something went wrong. Please try again.';
//   }
// }
