import 'package:YouCinema/ads/dosad_full_screen.dart';
import 'package:YouCinema/ads/unoad_full_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import 'package:provider/provider.dart' as provider;
import 'package:YouCinema/domain/entities/movie.dart';

import 'package:YouCinema/presentation/providers/providers.dart';
import 'package:YouCinema/presentation/providers/movies/movie_info_provider.dart';

import 'package:YouCinema/presentation/screens/movies/actor_details_screen.dart';
import 'package:YouCinema/presentation/screens/movies/similar_movie.dart';
import 'package:YouCinema/presentation/screens/movies/videos_movie.dart';
import 'package:translator/translator.dart';

class PublicidadProvider extends ChangeNotifier {
  bool _isPubliced = false;

  bool get isPubliced => _isPubliced;

  void setIsPubliced(bool value) {
    _isPubliced = value;
    notifyListeners();
  }
}

class TrailerPublicidadProvider extends ChangeNotifier {
  bool _isPubliced = false;

  bool get isPubliced => _isPubliced;

  void setIsPubliced(bool value) {
    _isPubliced = value;
    notifyListeners();
  }
}


class MovieScreen extends ConsumerStatefulWidget {

  static const name = 'movie-screen';

  final String movieId;

  const MovieScreen({
    super.key, 
    required this.movieId, required  child
  });

  @override
  MovieScreenState createState() => MovieScreenState();
}

class MovieScreenState extends ConsumerState<MovieScreen> {

  @override
  void initState() {
    super.initState();
    
    ref.read(movieInfoProvider.notifier).loadMovie(widget.movieId);
    ref.read(actorsByMovieProvider.notifier).loadActors(widget.movieId);

  }

  @override
  Widget build(BuildContext context) {

    final Movie? movie = ref.watch( movieInfoProvider )[widget.movieId];
    
    if ( movie == null ) {
      return const Scaffold(body: Center( child: CircularProgressIndicator( strokeWidth: 2)));
    }


    return Scaffold(
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [

          _CustomSliverAppBar(movie: movie),

          SliverList(delegate: SliverChildBuilderDelegate(

            (context, index) => _MovieDetails(movie: movie),
            
            childCount: 1
          ))
        ],
      ),
    );
  }
}

final isFavoriteProvider = FutureProvider.family((ref, int movieId) {
    //Emite un booleano y toma de argumento un entero
    final localStorageRepository = ref.watch(localStorageRepositoryProvider);
    
    return localStorageRepository.isMovieFavorite(movieId); // si esta en favoritos
  });


class _MovieDetails extends ConsumerWidget {

  
  
  final Movie movie;

   const _MovieDetails({required this.movie});

    Future<String> _translateOverview() async {
    final translator = GoogleTranslator();

    try {
      Translation translation = await translator.translate(movie.overview, from: 'es', to: 'ar');
      return translation.text;
    } catch (e) {
      print('Error translating overview: $e');
      return movie.overview; // En caso de error, devuelve el texto original
    }
  }

String _translateMonth(String gender) {
    // Agregar print para mostrar el valor de mesActual antes del switch
    print('Valor de mesActual antes del switch: $gender');
    
      switch (gender) {
    case 'Acción':
      return 'العمل';
    case 'Comedia':
      return 'كوميديا';
    case 'Crimen':
      return 'جريمة';
    case 'Drama':
      return 'دراما';
    case 'Historia':
      return 'تاريخ';
    case 'Familia':
      return 'عائلي';
    case 'Fantasía':
      return 'خيال';
    case 'Animación':
      return 'رسوم متحركة';
    case 'Música':
      return 'موسيقى';
    case 'Ciencia ficción':
      return 'خيال علمي';
    case 'Misterio':
      return 'غموض';
    case 'Aventura': 
      return 'مغامرة';
    case 'Romance':            
      return 'رومانسية';
    case 'Documental': 
      return 'فيلم وثائقي';
      // Agrega más casos según sea necesario para otros meses
      default:
        return gender; // Devuelve el mismo valor si no se encuentra una traducción
        
    }
}

  


  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final isFavoriteFuture = ref.watch(isFavoriteProvider(movie.id));
    final publicidadProvider = provider.Provider.of<PublicidadProvider>(context, listen: false);
    final trailerpublicidadProvider = provider.Provider.of<TrailerPublicidadProvider>(context, listen: false);

    final size = MediaQuery.of(context).size;
    final textStyles = Theme.of(context).textTheme;

    


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              // Imagen
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  movie.posterPath,
                  width: size.width * 0.3,
                ),
              ),

              const SizedBox( width: 10 ),

                      // Descripción traducida automáticamente
              FutureBuilder<String>(
                future: _translateOverview(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return SizedBox(
                      width: (size.width - 40) * 0.7,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(movie.originalTitle, style: textStyles.titleLarge),
                          Text(snapshot.data ?? movie.overview),
                        ],
                      ),
                    );
                  } else {
                    return const CircularProgressIndicator(); // Muestra un indicador de carga mientras se traduce
                  }
                },
              )

              // Descripción
              /*SizedBox(
                width: (size.width - 40) * 0.7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text( movie.title, style: textStyles.titleLarge ),
                    Text( movie.overview ),
                    
                    

                  ],
                ),
              )*/

            ],
          ),
        ),

         const SizedBox( height: 30 ),

        // Generos de la película
        Column(
          
          children: [
            Center(
              child: Wrap(
                children: [
                  ...movie.genreIds.map((gender) => Container(
                    

                    margin: const EdgeInsets.only( right: 10),
                    child: Chip(
                      backgroundColor: const Color.fromRGBO(42, 252, 252, 1),
                      //label: Text( gender ),
                      label: Text(_translateMonth(gender)),
                      shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(15)
                      ),
                    ),
                  ))
                ],
              ),
            ),
            const SizedBox(height: 10),
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
               children: [
                Text(
                        isFavoriteFuture.when(
                          loading: () => '',
                          data: (isFavorite) => isFavorite
                            ? 'تمت إضافتها إلى المفضلة'
                            : 'اضافة الى المفضلة',
                          error: (_, __) => throw UnimplementedError(),
                        ),
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 20,
                          color: isFavoriteFuture.when(
                            loading: () => null,
                            data: (isFavorite) => isFavorite ? Colors.red : null,
                            error: (_, __) => throw UnimplementedError(),
                          ),
                        ),
                      ),
                 
                 IconButton(
                     onPressed: () async {

                     await ref.read(favoriteMoviesProvider.notifier).toggleFavorite(movie);
                     // se invalida para que vuelva hacer la peticion y confirme
                     ref.invalidate(isFavoriteProvider(movie.id));

                     },
                     icon: isFavoriteFuture.when(
                       //loading: Cuando se realiza la peticion
                       loading: () => const CircularProgressIndicator(strokeWidth: 2),
                       data: (isFavorite) => isFavorite
                         ? const Icon(Icons.favorite_rounded, color:Colors.red, size: 35)
                         : const Icon(Icons.favorite_border, size: 35),
                       error: ( _ , __ ) => throw UnimplementedError(),
                     
                       ),
                     //icon: const Icon(Icons.favorite_border),
                     //icon: const Icon(Icons.favorite_rounded, color:Colors.red)
                  ),
               ],
             ),

            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text('العنوان الأصلي: ${movie.originalTitle} ',
               style: textStyles.titleMedium?.copyWith( color: Colors.black )),
              ),

            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text('تاريخ الافراج عنه: ${movie.releaseDate.year}/${movie.releaseDate.month}/${movie.releaseDate.day} ',
               style: textStyles.bodyLarge?.copyWith( color: Colors.black )),
              ),

          ],
        ),

        const SizedBox( height: 30 ),


        // Salta a la pantalla de videos
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(
                    child: FilledButton(
                      onPressed:() async { 
                                                      
                                          if (publicidadProvider.isPubliced ) {
                                                          context.read<PublicidadProvider>().setIsPubliced(false);  
                                                          Navigator.push(context, 
                                                                      MaterialPageRoute(
                                                                        builder: (context) => SimilarMovie( 
                                                                          movieId: movie.id.toString()
                                                                      ),
                                                                      ));
                                                            //volver(); // Si recogerPremioPressed es true, llama a la función volver
                                                          } else {
                                                            //_handleRecogerPremioPressed(); // Si recogerPremioPressed es false, llama a _handleRecogerPremioPressed
                                                          provider.Provider.of<PublicidadProvider>(context, listen:false).setIsPubliced(true); 
                                                          
                                                          Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                  builder: (context) => const AdFullScreen(),
                                                                ),
                                                              );
                                                              
                                                        }
                                                    },  
                      child: const Text('أفلام مماثلة',
                             style:  TextStyle(
                                    fontWeight: FontWeight.bold,
                                    // Otros estilos según tus necesidades
                                  ),),
                            ),
                        ),
                                                            /* onPressed:() async { 
                                                      
                                                        if (publicidadProvider.isPubliced ) {
                                                          playSound();
                                                          Navigator.push(context, 
                                                                      MaterialPageRoute(
                                                                        builder: (context) => SimilarMovie( 
                                                                          movieId: movie.id.toString()
                                                                      ),
                                                                      )),
                                                            //volver(); // Si recogerPremioPressed es true, llama a la función volver
                                                          } else {
                                                            //_handleRecogerPremioPressed(); // Si recogerPremioPressed es false, llama a _handleRecogerPremioPressed
                                                          Provider.of<PublicidadProvider>(context, listen:false).setIsPubliced(true); 
                                                          stopAudio();
                                                          Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                  builder: (context) => const AdFullScreen(),
                                                                ),
                                                              );
                                                              
                                                        }
                                                    }, */
                  ),
                Padding(
                  padding: const EdgeInsets.all(2),
                  child: Center(
                    child: FilledButton(
                      onPressed:() async { 
                                                      
                               if (trailerpublicidadProvider.isPubliced ) {
                                            context.read<TrailerPublicidadProvider>().setIsPubliced(false);  
                                                  Navigator.push(context, 
                                                    MaterialPageRoute(
                                                    builder: (context) => VideosMovie( 
                                                    movieId: movie.id.toString()
                                                              ),
                                                              ));
                                                            //volver(); // Si recogerPremioPressed es true, llama a la función volver
                               } else {
                                                            //_handleRecogerPremioPressed(); // Si recogerPremioPressed es false, llama a _handleRecogerPremioPressed
                                      provider.Provider.of<TrailerPublicidadProvider>(context, listen:false).setIsPubliced(true); 
                                                          
                                          Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                  builder: (context) => const DosAdFullScreen(),
                                                                ),
                                                              );
                                                              
                                                        }
                                                    },  //Watch Trailer
                      child: const Text(
                                  'مشاهدة اعلان',
                                  style:  TextStyle(
                                    fontWeight: FontWeight.bold,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                )
                      /*(movie.title.length >11)
                            ? Text(
                                  'Trailer: ${movie.originalTitle.substring(0, 11)}..',
                                  style: const TextStyle(
                                    // Agrega cualquier estilo adicional aquí
                                    //fontSize: 16.0,
                                    fontWeight: FontWeight.bold,
                                    // Otros estilos según tus necesidades
                                  ),
                                )
                              : Text(
                                  'Tráiler: ${movie.originalTitle}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),*/

                         // : Text('Trailer: ${movie.title}'),
                      ),
                  ),
                    
                  ),
          ],
        ),
        
                                  

          const SizedBox( height: 30 ),

        _ActorsByMovie(movieId: movie.id.toString() ),
            
        const SizedBox(height: 30 ),
      ],
      
    );
    
  }
}


//------------------------------------------------------------------------------------------
//-------------------------------------------------------------------------------------------

class _ActorsByMovie extends ConsumerWidget {

  final String movieId;

  const _ActorsByMovie({required this.movieId});

  @override
  Widget build(BuildContext context, ref) {
    

    final actorsByMovie = ref.watch( actorsByMovieProvider );

    if ( actorsByMovie[movieId] == null ) {
      return const CircularProgressIndicator(strokeWidth: 2);
    }
    final actors = actorsByMovie[movieId]!;
    
    return Column(
      children: [
        const SizedBox(
          child:Text('اضغط على الممثل/الممثلة لرؤية معلوماتهم.',
          )
        ),
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: actors.length,
            
            itemBuilder: (context, index) {
              final actor = actors[index];

              return GestureDetector(
                onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ActorDetailsScreen(actorName: actor.name, actorFoto: actor.profilePath),
                ),
              );
            },
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  width: 135,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
              
                      // Actor Photo
                      FadeInRight(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            actor.profilePath,
                            height: 180,
                            width: 135,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
              
                      // Nombre
                      const SizedBox(height: 5,),
              
                      Text(actor.name, maxLines: 2 ),
                      Text(actor.character ?? '', 
                        maxLines: 2,
                        style: const TextStyle( fontWeight: FontWeight.bold, overflow: TextOverflow.ellipsis ),
                    ),
              
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        
      ],
    );
    

  }
}

 //final isFavoriteProvider = FutureProvider.family((ref, int movieId) {
    //Emite un booleano y toma de argumento un entero
    //final localStorageRepository = ref.watch(localStorageRepositoryProvider);
    
    //return localStorageRepository.isMovieFavorite(movieId); // si esta en favoritos
  //});



class _CustomSliverAppBar extends ConsumerWidget {

  final Movie movie;

  const _CustomSliverAppBar({
    required this.movie
  });

 

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    //final isFavoriteFuture = ref.watch(isFavoriteProvider(movie.id));

    final size = MediaQuery.of(context).size;

    return SliverAppBar(
      backgroundColor: Colors.black,
      expandedHeight: size.height * 0.7,
      foregroundColor: Colors.white,
      //actions: [
        //IconButton(
          //onPressed: () async {

           //await ref.read(favoriteMoviesProvider.notifier).toggleFavorite(movie);
           // se invalida para que vuelva hacer la peticion y confirme
           //ref.invalidate(isFavoriteProvider(movie.id));

          //},
          //icon: isFavoriteFuture.when(
            //loading: Cuando se realiza la peticion
            //loading: () => const CircularProgressIndicator(strokeWidth: 2),
            //data: (isFavorite) => isFavorite
              //? const Icon(Icons.favorite_rounded, color:Colors.red)
             // : const Icon(Icons.favorite_border),
           // error: ( _ , __ ) => throw UnimplementedError(),
           
           // ),
          //icon: const Icon(Icons.favorite_border),
          //icon: const Icon(Icons.favorite_rounded, color:Colors.red)
         // )
      //],
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        // title: Text( 
        //   movie.title,
        //   style: const TextStyle(fontSize: 20),
        //   textAlign: TextAlign.start,
        // ),
        background: Stack(
          children: [

            SizedBox.expand(
              child: Image.network(
                movie.posterPath,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if ( loadingProgress != null ) return const SizedBox();
                  return FadeIn(child: child);
                },
              ),
            ),

            const _CustomGradient(
              begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    stops: [0.0, 0.3],
                    colors: [
                      Colors.black54,
                      Colors.transparent,
                      
                    ]
              ),

            const _CustomGradient(
              begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.8, 1.0],
                    colors: [
                      Colors.transparent,
                      Colors.black54  
                    ]
              ),

            const _CustomGradient(
              begin: Alignment.topLeft,
                    stops: [0.0, 0.3],
                    colors: [
                      Colors.black87,
                      Colors.transparent,
                    ]
            )
          ],
        ),
      ),
    );
  }
}

class _CustomGradient  extends StatelessWidget {
 
  final AlignmentGeometry  begin;
  final AlignmentGeometry end;
  final List<double> stops;
  final List<Color> colors;


  const _CustomGradient ({
    super.key, 
    this.begin = Alignment.centerLeft,
    this.end = Alignment.centerRight,
    required this.stops, 
    required this.colors});

  @override
  Widget build(BuildContext context) {
     return SizedBox.expand(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: begin,
                    end: end,
                    stops: stops,
                    colors: colors,)
                )
              ),
            );
  }
}



