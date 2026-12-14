import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

class FireAuthServices {
  Future<void> 
  signupWithEmailAndPassword({
     required String name,
    required String EmailAdress,
    required String passwrod,
  }) async {
    try {
     final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: EmailAdress,
        password: passwrod,
      );
      String uid = credential.user!.uid;
      FirebaseFirestore.instance.collection('users').doc(uid).set({
        'uid': uid,
        'name': name,
        'email' : EmailAdress,
        'createdAT': FieldValue.serverTimestamp(),
      });

    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }
  
/*Future<void> signupWithEmailAndPassword({
  required String name,
  required String EmailAdress,
  required String passwrod,
}) async {
  try {
    final credential =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: EmailAdress.trim(),
      password: passwrod,
    );

    final user = credential.user;

    if (user == null) {
      throw Exception('Account creation failed.');
    }

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .set({
      'uid': user.uid,
      'name': name.trim(),
      'email': EmailAdress.trim(),
      'createdAT': FieldValue.serverTimestamp(),
    });
  } on FirebaseAuthException catch (e) {
    debugPrint('Signup error: ${e.code} - ${e.message}');
    rethrow;
  } catch (e) {
    debugPrint('Signup error: $e');
    rethrow;
  }
}
*/

  Future<void> signinWithEmailAndPassword({
    required String EmailAdress,
    required String passwrod,
  }) async {
    try {
  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: EmailAdress,
    password: passwrod
  );
}

on FirebaseAuthException catch (e) {
  if (e.code == 'user-not-found') {
    print('No user found for that email.');
  } else if (e.code == 'wrong-password') {
    print('Wrong password provided for that user.');
  }

}}
  

/* on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      throw Exception('No account found for this email.');
    } else if (e.code == 'wrong-password') {
      throw Exception('Incorrect password.');
    } else if (e.code == 'invalid-credential') {
      throw Exception('Invalid email or password.');
    } else if (e.code == 'invalid-email') {
      throw Exception('Please enter a valid email address.');
    } else if (e.code == 'user-disabled') {
      throw Exception('This account has been disabled.');
    } else if (e.code == 'too-many-requests') {
      throw Exception('Too many attempts. Please try again later.');
    } else {
      throw Exception(e.message ?? 'Authentication failed.');
    }
  }
} */
 
  // Google Sign-In (google_sign_in 7.x)
  Future<void> signInWithGoogle() async {
  try {
    UserCredential userCredential;

    if (kIsWeb) {
      // Google Sign-In for Chrome / Web
      final GoogleAuthProvider provider = GoogleAuthProvider();

      userCredential =
          await FirebaseAuth.instance.signInWithPopup(provider);
    } else {
      // Google Sign-In for Android / iOS
      await GoogleSignIn.instance.initialize();

      final GoogleSignInAccount googleUser =
          await GoogleSignIn.instance.authenticate();

      final GoogleSignInAuthentication googleAuth =
          googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
    }

    final user = userCredential.user;

    if (user != null) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .set({
        'uid': user.uid,
        'name': user.displayName ?? '',
        'email': user.email ?? '',
        'photoURL': user.photoURL ?? '',
        'createdAT': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }
  } catch (e) {
    print('Google login error: $e');
    rethrow;
  }
}
  }
  

  
  