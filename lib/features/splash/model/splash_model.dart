enum SplashStatus { initial, loading, noInternet, navigate }

class SplashModel {
  final SplashStatus status;

  const SplashModel({required this.status});
}
