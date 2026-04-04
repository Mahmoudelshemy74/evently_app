import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class DataValidator {
  static Future<User?> createAccountWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      await credential.user?.updateDisplayName(name);

      return credential.user;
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

  // Name Validation
  static String? nameValidation(String name, AppLocalizations localization) {
    if (name.trim().isEmpty) {
      return localization.nameRequired;
    }
    final nameRegex = RegExp(r'^[a-zA-Z\u0621-\u064A\s]+$');
    if (!nameRegex.hasMatch(name)) {
      return localization.invalidName;
    }
    return null;
  }

  // Email Validation
  static String? emailValidation(String email, AppLocalizations localization) {
    if (email.trim().isEmpty) {
      return localization.emailRequired;
    }
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$",
    );
    if (!emailRegex.hasMatch(email)) {
      return localization.invalidEmail;
    }
    return null;
  }

  // Password Validation
  static String? passwordValidation(
    String password,
    AppLocalizations localization,
  ) {
    if (password.isEmpty) {
      return localization.passwordRequired;
    }
    final passwordRegex = RegExp(r'^[0-9]{0,10}$');
    if (!passwordRegex.hasMatch(password)) {
      return localization.invalidPassword;
    }
    return null;
  }

  // Password Confirmation Validation
  static String? passwordValidatePasswordConfirmation(
    String password,
    String passwordConfirmation,
    AppLocalizations localization,
  ) {
    if (passwordConfirmation.isEmpty) {
      return localization.passwordConfirmationRequired;
    }
    if (password != passwordConfirmation) {
      return localization.passwordsDoNotMatch;
    }
    return null;
  }
}
