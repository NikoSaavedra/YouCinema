import 'package:YouCinema/config/plugins/admob_plugin.dart';
import 'package:YouCinema/presentation/screens/movies/actor_details_screen.dart';
import 'package:YouCinema/presentation/screens/movies/movie_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart';
import 'presentation/splash_screen/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart' as provider;


Future<void> main() async{

  await dotenv.load(fileName: '.env');
  
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  await Firebase.initializeApp(); // Inicializa Firebase//initializeDateFormatting();
  await AdmobPlugin.initialize();

  runApp(
    const ProviderScope(child: MyApp() )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MultiProvider(
      providers: [
        provider.ChangeNotifierProvider(create: (context) => PublicidadProvider()),
        provider.ChangeNotifierProvider(create: (context) => TrailerPublicidadProvider()),
        provider.ChangeNotifierProvider(create: (context) => WikiPublicidadProvider()),
      ],
      child:const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      ),
    );
  }
}
