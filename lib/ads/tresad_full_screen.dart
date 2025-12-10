import 'package:YouCinema/ads/admob_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';


class TresAdFullScreen extends ConsumerWidget {
  
  const TresAdFullScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref ) {

    final interstitialAdAsync = ref.watch( tresadInterstitialProvider );

    ref.listen(tresadInterstitialProvider, (previous, next) {
      if ( !next.hasValue ) return;
      if( next.value == null ) return;

      next.value!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (_) {
          // Anuncio cerrado, navega a ScreenSiluetas
          
          
          Navigator.of(context).pop();
        },
      );

      next.value!.show();
    });
    

    if ( interstitialAdAsync.isLoading ) {
      return const Scaffold(
        body: Center( child: Text('Loading advertising...'), ),
      );
    }


    
    return const  Scaffold(
      body:  Center(
        child: Text('Thanks for waiting...'),
      ),
    );
  }
}