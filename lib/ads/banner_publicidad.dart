import 'package:YouCinema/ads/admob_providers.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class BannerPublicidad extends ConsumerWidget {
  const BannerPublicidad({super.key});

  @override
 
  Widget build(BuildContext context, ref ) {

    final adBannerAsync = ref.watch( adBannerProvider );

    return  Positioned(
          top: MediaQuery.of(context).size.height * 0.8,
          
          child: Container(
            child: adBannerAsync.when(
              data: (bannerAd) => SizedBox(
                width: bannerAd.size.width.toDouble(),
                height: bannerAd.size.height.toDouble(),
                child: AdWidget( ad: bannerAd ),
              ), 
              error: (_, __) => const SizedBox(),
              loading: () => const SizedBox(),
            ),
          ),
        );    
  }
}