import 'package:client/core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'core/network/connectivity_service.dart';
import 'core/routing/app_startup.dart';
import 'features/splash/viewmodel/splash_state.dart';

void main() {
  WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // 🔹 Core services
        Provider<ConnectivityService>(
          create: (_) => ConnectivityService(),
        ),

        // 🔹 Splash ViewModel (STATE MANAGEMENT)
        ChangeNotifierProvider<SplashState>(
          create: (context) =>
              SplashState(context.read<ConnectivityService>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: AppStartup.initialPage(),
        theme: AppTheme.darkThemeMode,
      ),
    );
  }
}
