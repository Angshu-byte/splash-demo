import 'package:client/features/auth/view/pages/login_page.dart';
import 'package:client/features/auth/view/pages/signup_page.dart';
import 'package:client/features/home/view/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodel/splash_state.dart';
import '../../model/splash_model.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashState>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      body: Consumer<SplashState>(
        builder: (context, vm, __) {
          final status = vm.model.status;

          // Handle navigation logic (keep this the same)
          if (status == SplashStatus.navigate) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            });
            return const SizedBox.shrink();
          }

          return SafeArea(
            // Ensures content stays away from notches/home bars
            child: Stack(
              children: [
                // 1. CENTER: Logo and Loading
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/tree.png',
                        width: 140,
                        height: 140,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 24),
                      if (status == SplashStatus.loading ||
                          status == SplashStatus.initial)
                        const CircularProgressIndicator(
                          color: Colors.blue,
                        ), // Ensure color is visible
                      if (status == SplashStatus.noInternet)
                        _buildErrorContent(vm),
                    ],
                  ),
                ),

                // 2. BOTTOM: Brand text
                const Positioned(
                  bottom: 40, // Fixed height from bottom
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Text(
                        'Powered by',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          letterSpacing: 1.1,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Qwertcorp',
                        style: TextStyle(
                          color: Colors
                              .black, // Forced black for visibility
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorContent(SplashState vm) {
    return Column(
      children: [
        const Text(
          'No Internet Connection',
          style: TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        TextButton.icon(
          onPressed: vm.retry,
          icon: const Icon(Icons.refresh),
          label: const Text('Retry'),
        ),
      ],
    );
  }
}
