import 'package:flutter/foundation.dart'; // For kIsWeb
import 'package:flutter_native_splash/flutter_native_splash.dart';

import '../../../core/network/connectivity_service.dart';
import '../model/splash_model.dart';

class SplashState extends ChangeNotifier {
  final ConnectivityService _connectivityService;

  SplashModel _model = const SplashModel(
    status: SplashStatus.initial,
  );

  SplashModel get model => _model;

  SplashState(this._connectivityService);

  /// Initializes the splash logic.
  /// Called after the first frame to avoid "setState() during build" error.
  Future<void> init() async {
    // FlutterNativeSplash.remove();
    // 1. Move to loading state
    _update(SplashStatus.loading);

    // 2. Add a slight delay for smooth transition (optional)
    await Future.delayed(const Duration(seconds: 1));

    // 3. Check connectivity
    final hasInternet = await _connectivityService.hasInternet();

    if (!hasInternet) {
      _handleCompletion(SplashStatus.noInternet);
      return;
    }

    // 4. Success path
    _handleCompletion(SplashStatus.navigate);
  }

  void retry() {
    init();
  }

  /// Combined method to update UI and remove native splash
  void _handleCompletion(SplashStatus status) {
    _update(status);

    // Only call remove on Mobile. On Web, this is a no-op or handled by index.html.
    if (!kIsWeb) {
      FlutterNativeSplash.remove();
    }
  }

  void _update(SplashStatus status) {
    if (_model.status == status)
      return; // Optimization: don't notify if status hasn't changed
    _model = SplashModel(status: status);
    notifyListeners();
  }
}
