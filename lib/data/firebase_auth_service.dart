import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  Future<User?> createUserWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    try {
    UserCredential credential =  await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = credential.user;
      await user?.updateDisplayName(name);
      return user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<User?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = credential.user;
      await user?.updateDisplayName(email);
      return user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided.');
      } else if (e.code == 'invalid-credential') {
        print('Invalid credentials.');
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }
}