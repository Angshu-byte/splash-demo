import 'package:client/features/auth/view/pages/signup_page.dart';
import 'package:client/features/home/view/pages/home_page.dart';
import 'package:flutter/material.dart';

import '../platform/platform_info.dart';
import '../../features/splash/view/pages/splash_page.dart';

class AppStartup {
  static Widget initialPage() {
    return PlatformInfo.isWeb
        ? const SignupPage() // web → no splash
        : const SplashPage(); // mobile → splash
  }
}
