import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/providers/app_config_provider.dart';
import 'package:evently_app/data/firebase_auth_service.dart';
import 'package:evently_app/screens/Home%20Screen/home_screen.dart';
import 'package:evently_app/screens/sign%20up/sign_up.dart';
import 'package:evently_app/utils/data_validator.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/Login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isPassWordHidden = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    var localization = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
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
                  localization.loginToYourAccount,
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
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text(localization.forgetPassword),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: .stretch,
              children: [
                FilledButton(
                  onPressed: () async {
                    if (isLoading) return;
                    if (formKey.currentState!.validate()) {
                      setState(() {
                        isLoading = true;
                      });
                      FirebaseAuthService authService = FirebaseAuthService();
                      var user = await authService.signInWithEmailAndPassword(
                        emailController.text,
                        passwordController.text,
                      );
                      print(user?.uid);
                      print(user?.displayName);
                      setState(() {
                        isLoading = false;
                      });
                      if (user != null) {
                        Navigator.pushReplacementNamed(
                        context,
                        HomeScreen.routeName,
                      );
                      }
                      
                    }
                  },
                  child: isLoading
                      ? CircularProgressIndicator(
                          color: theme.colorScheme.surface,
                        )
                      : Text(localization.login),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: .center,
              children: [
                Text(localization.dontHaveAnAccount),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, SignUpScreen.routeName);
                  },
                  child: Text(localization.signup),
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
                      localization.loginWithGoogle,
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
    );
  }
}
