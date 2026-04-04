import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/providers/app_config_provider.dart';
import 'package:evently_app/screens/App%20setup/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppSetup extends StatelessWidget {
  static const routeName = '/AppSetup';
  const AppSetup({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).colorScheme;
    var height = MediaQuery.of(context).size.height;
    var appConfigProvider = Provider.of<AppConfigProvider>(context);
    var localization = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                height: height * 0.18,
                appConfigProvider.isDark
                    ? "assets/images/Eventlylogo.png"
                    : "assets/images/Eventlylogo.png",
              ),
              Expanded(
                child: Image.asset(
                  appConfigProvider.isDark
                      ? "assets/images/AppSetupLDark.png"
                      : "assets/images/AppSetupLight.png",
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    localization.personalizeTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
              Text(
                localization.personalizeSubtitle,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Row(
                children: [
                  Text(
                    localization.language,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium!.copyWith(color: theme.primary),
                  ),
                  Spacer(),
                  _buildItemSelctor(
                    Text(
                      localization.english,
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        color: appConfigProvider.isEn
                            ? theme.surface
                            : theme.primary,
                      ),
                    ),
                    appConfigProvider.isEn,
                    () => appConfigProvider.changeLocale('en'),
                    context,
                  ),
                  _buildItemSelctor(
                    Text(
                      localization.arabic,
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        color: appConfigProvider.isEn
                            ? theme.primary
                            : theme.surface,
                      ),
                    ),
                    !appConfigProvider.isEn,
                    () => appConfigProvider.changeLocale('ar'),
                    context,
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    localization.theme,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium!.copyWith(color: theme.primary),
                  ),
                  Spacer(),
                  _buildItemSelctor(
                    Icon(
                      Icons.light_mode,
                      color: appConfigProvider.isDark
                          ? theme.primary
                          : theme.surface,
                      size: 20,
                    ),
                    !appConfigProvider.isDark,
                    () => appConfigProvider.changeThemeMode(ThemeMode.light),
                    context,
                  ),
                  _buildItemSelctor(
                    Icon(
                      Icons.dark_mode_outlined,
                      color: appConfigProvider.isDark
                          ? theme.surface
                          : theme.primary,
                      size: 20,
                    ),
                    appConfigProvider.isDark,
                    () => appConfigProvider.changeThemeMode(ThemeMode.dark),
                    context,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        LoginScreen.routeName,
                      );
                    },
                    child: Text(localization.letsStart), 
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildItemSelctor(
  Widget content,
  bool isSelected,
  VoidCallback onTap,
  BuildContext context,
) {
  var theme = Theme.of(context).colorScheme;
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? theme.primary : theme.primary.withAlpha(20),
          border: Border.all(width: 0.5, color: theme.primary),
        ),
        child: content,
      ),
    ),
  );
}
