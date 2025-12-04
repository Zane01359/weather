import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class WeatherIconImage extends StatelessWidget {
  const WeatherIconImage(
      {super.key, required this.iconUrl, required this.size});
  final String iconUrl;
  final double size;

  bool _isSunIcon(String iconUrl) {
    // Check if it's a clear sky icon (sunny)
    return iconUrl.contains('01d') || iconUrl.contains('01n');
  }

  @override
  Widget build(BuildContext context) {
    // Show custom sun image for clear sky icons
    if (_isSunIcon(iconUrl)) {
      return Image.asset(
        'assets/sun.png',
        width: size,
        height: size,
        fit: BoxFit.contain,
      );
    }

    // For other weather conditions, use the default API icon
    return CachedNetworkImage(
      imageUrl: iconUrl,
      width: size,
      height: size,
    );
  }
}
