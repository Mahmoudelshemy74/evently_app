import 'package:evently_app/core/providers/app_config_provider.dart';
import 'package:evently_app/screens/App%20setup/app_setup.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = '/splash-screen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushNamed(context, AppSetup.routeName);
    });
  }

  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      body: Column(
        children: [
          Row(),
          Expanded(
            child: Image.asset(
              '${provider.isDark ? 'assets/images/EventlyDarkLogo.png' : 'assets/images/Eventlylogo.png'}',
              width: width * 0.85,
            ),
          ),
          Image.asset('assets/images/RouteLogo.png', width: width * 0.5),
        ],
      ),
    );
  }
}
