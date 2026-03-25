import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import '../services/ad_service.dart';

/// Displays a banner ad at the bottom of the screen.
/// Shows nothing if the ad hasn't loaded yet (graceful fallback).
class BannerAdWidget extends StatelessWidget {
  const BannerAdWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdService>(
      builder: (context, adService, _) {
        if (!adService.isBannerLoaded || adService.bannerAd == null) {
          return const SizedBox(height: 50);
        }
        return SafeArea(
          top: false,
          child: SizedBox(
            width: adService.bannerAd!.size.width.toDouble(),
            height: adService.bannerAd!.size.height.toDouble(),
            child: AdWidget(ad: adService.bannerAd!),
          ),
        );
      },
    );
  }
}
