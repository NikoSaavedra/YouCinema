import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
//import 'package:intl/intl.dart';
import 'package:YouCinema/presentation/providers/providers.dart';
import 'package:YouCinema/presentation/widgets/movies/imagen_3D.dart';
import 'package:YouCinema/presentation/widgets/widgets.dart';
//import 'package:translator/translator.dart';



class HomeView extends ConsumerStatefulWidget {
  
  const HomeView({super.key});

  @override
  HomeViewState createState() => HomeViewState();
  
}

class HomeViewState extends ConsumerState<HomeView> {

String mesActual = ''; // Variable de instancia para almacenar el mes actual


  @override
  void initState() {
    super.initState();
    
    ref.read( nowPlayingMoviesProvider.notifier ).loadNextPage();
    ref.read( popularMoviesProvider.notifier ).loadNextPage();
    ref.read( topRatedMoviesProvider.notifier ).loadNextPage();
    ref.read( upcomingMoviesProvider.notifier ).loadNextPage();
  }

  @override
  Widget build(BuildContext context) {

    //final initialLoading = ref.watch(initialLoadingProvider); // Despues borrar cada archivo
    //if ( initialLoading ) return const FullScreenLoader();//PANTALLA INICIAL CON LOGO
    
    final slideShowMovies = ref.watch( moviesSlideshowProvider ); // una lista de 6 peliculas
    final nowPlayingMovies = ref.watch( nowPlayingMoviesProvider ); // En cine
    final popularMovies = ref.watch( popularMoviesProvider );
    final topRatedMovies = ref.watch( topRatedMoviesProvider );
    final upcomingMovies = ref.watch( upcomingMoviesProvider ); // Proximamente

    //final now = DateTime.now();
    //final formatter = DateFormat('EEEE dd', 'es_ES'); 
    //final monthFormat = DateFormat.yMMMM('es_ES');       // Mostrar la fecha actual
    //final formattedDate = formatter.format(now);
    //final mesActual = monthFormat.format(now).substring(0, 10);
    
    // Agregar la conversión de nombres de mes
    
  
    // Función para traducir el nombre del 
    
    // Función para traducir el nombre del mes
 /* String _translateMonth(String mesActual) {
    // Agregar print para mostrar el valor de mesActual antes del switch
    print('Valor de mesActual antes del switch: $mesActual');
    
    /*if (mesActual == 'diciembre') {
      return 'This month of December';
    }else{
       return 'enero';
    }*/
    switch (mesActual) {
      case 'enero':
        return 'January';
      case 'febrero':
        return 'February';
      case 'marzo':
        return 'March';
      case 'abril':
        return 'April';
      case 'mayo':
        return 'May';
      case 'junio':
        return 'June';
      case 'julio':
        return 'July';
      case 'agosto':
        return 'August';
      case 'septiembre':
        return 'September';
      case 'octubre':
        return 'October';
      case 'noviembre':
        return 'November';
      case 'diciembre':
        return 'December';
      // Agrega más casos según sea necesario para otros meses
      default:
        return mesActual; // Devuelve el mismo valor si no se encuentra una traducción
        
    }
  }
        
    final translatedMonth = _translateMonth(mesActual);*/

   


    return CustomScrollView(
      slivers: [

        const SliverAppBar(
          backgroundColor: Color.fromRGBO(240, 151, 233, 1),
          floating: true,
          flexibleSpace: FlexibleSpaceBar(
            title: CustomAppbar(),
          ),
        ),


        SliverList(delegate: SliverChildBuilderDelegate(
          (context, index) {
              return Column(
                  children: [
                    
                    
                    //const SizedBox(height:5),

                    //const MyImagen3D(),
              
                    const SizedBox(height:10),
              
                    MoviesSlideshow(movies: slideShowMovies ),
              
                    MovieHorizontalListview(
                      movies: nowPlayingMovies,
                      title: 'في المسارح',
                      subTitle:'اليوم', //formattedDate, // Envio el dia actual
                      loadNextPage: () =>ref.read(nowPlayingMoviesProvider.notifier).loadNextPage()
                      
                    ),
                  
                    const SizedBox(height:25),

                    

                    MovieHorizontalListview(
                      movies: upcomingMovies,
                      title:'قريباً' ,
                      
                      subTitle: 'هذا الشهر',
                      loadNextPage: () =>ref.read(upcomingMoviesProvider.notifier).loadNextPage()
                    ),
              
                    MovieHorizontalListview(
                      movies: popularMovies,
                      title: 'شائع',
                      // subTitle: '',
                      loadNextPage: () =>ref.read(popularMoviesProvider.notifier).loadNextPage()
                    ),
              
                    MovieHorizontalListview(
                      movies: topRatedMovies,
                      title: 'أفضل تصنيف',
                      subTitle: 'منذ الابد',
                      loadNextPage: () =>ref.read(topRatedMoviesProvider.notifier).loadNextPage()
                    ),

                    const SizedBox( height: 10 ),
              
              
                  ],
                );
          },
          childCount: 1
        )),

      ]
    );
  }
}