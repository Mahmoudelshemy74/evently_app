import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/providers/app_config_provider.dart';
import 'package:evently_app/data/firebase_auth_service.dart';
import 'package:evently_app/screens/App%20setup/login/login_screen.dart';
import 'package:evently_app/utils/data_validator.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatefulWidget {
  static const routeName = '/Sign';
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isPassWordHidden = true;
  bool isPassWordHiddenForConfirm = true;
  bool isLoading = false;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    var localization = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SafeArea(
                child: Row(
                  mainAxisAlignment: .center,
                  children: [
                    Image.asset(
                      provider.isDark
                          ? "assets/images/evently-dark-screen-evently-logo.png"
                          : "assets/images/login-light-screen-evently-logo.png",
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Text(
                    localization.createYourAccount,
                    style: theme.textTheme.titleLarge!.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
              Form(
                key: formKey,
                child: Column(
                  spacing: 16,
                  children: [
                    TextFormField(
                      validator: (name) => DataValidator.nameValidation(
                        name ?? "",
                        localization,
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: nameController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.user_outline),
                        hintText: localization.enterYourName,
                      ),
                    ),
                    TextFormField(
                      validator: (email) => DataValidator.emailValidation(
                        email ?? "",
                        localization,
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: emailController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.sms_outline),
                        hintText: localization.enterYourEmail,
                      ),
                    ),
                    TextFormField(
                      validator: (password) => DataValidator.passwordValidation(
                        password ?? "",
                        localization,
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: passwordController,
                      obscureText: isPassWordHidden,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.lock_1_outline),
                        hintText: localization.enterYourPassword,
                        suffixIcon: InkWell(
                          onTap: () {
                            setState(() {
                              isPassWordHidden = !isPassWordHidden;
                            });
                          },
                          child: Icon(
                            isPassWordHidden
                                ? Iconsax.eye_slash_outline
                                : Iconsax.eye_outline,
                          ),
                        ),
                      ),
                    ),
                    TextFormField(
                      validator: (value) =>
                          DataValidator.passwordValidatePasswordConfirmation(
                            passwordController.text,
                            value ?? "",
                            localization,
                          ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: confirmPasswordController,
                      obscureText: isPassWordHiddenForConfirm,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.lock_1_outline),
                        hintText: localization.confirmYourPassword,
                        suffixIcon: InkWell(
                          onTap: () {
                            setState(() {
                              isPassWordHiddenForConfirm =
                                  !isPassWordHiddenForConfirm;
                            });
                          },
                          child: Icon(
                            isPassWordHiddenForConfirm
                                ? Iconsax.eye_slash_outline
                                : Iconsax.eye_outline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton(
                    onPressed: () async {
                      if (isLoading) return;
                      if (formKey.currentState!.validate()) {
                        setState(() => isLoading = true);
                        FirebaseAuthService authService = FirebaseAuthService();
                        var user = await authService
                            .createUserWithEmailAndPassword(
                              emailController.text,
                              passwordController.text,
                              nameController.text,
                            );
                        setState(() => isLoading = false);
                        if (user != null) {
                          Navigator.pushReplacementNamed(
                            context,
                            LoginScreen.routeName,
                          );
                        }
                      }
                    },
                    child: isLoading
                        ? CircularProgressIndicator(
                            color: theme.colorScheme.surface,
                          )
                        : Text(localization.signup),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text(localization.alreadyHaveAnAccount),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        LoginScreen.routeName,
                      );
                    },
                    child: Text(localization.login),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: theme.colorScheme.onSurface.withAlpha(60),
                    ),
                  ),
                  Text(
                    localization.or,
                    style: theme.textTheme.titleSmall!.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: theme.colorScheme.onSurface.withAlpha(60),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {},
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: .spaceEvenly,
                    children: [
                      Brand(Brands.google),
                      Text(
                        localization.signUpWithGoogle,
                        style: theme.textTheme.titleSmall!.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
