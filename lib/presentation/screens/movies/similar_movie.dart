import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:YouCinema/config/helpers/human_formats.dart';
import 'package:YouCinema/config/router/app_router.dart';
import 'package:YouCinema/domain/entities/movie.dart';
import 'package:YouCinema/presentation/providers/movies/movie_info_provider.dart';
import 'package:YouCinema/presentation/providers/movies/similar_movie_provider.dart';



class SimilarMovie extends ConsumerStatefulWidget {
  

  static const name = 'similar-movie';

  final String movieId;
  

  const SimilarMovie({super.key, 
  required this.movieId
  
  });

  @override
  SimilarMovieState createState() => SimilarMovieState();
}

class SimilarMovieState extends ConsumerState<SimilarMovie> {
 

  @override
  void initState() {
    super.initState();
    
    ref.read( similarMoviesProvider.notifier ).loadMovies(widget.movieId);

  }
  

  @override
  Widget build(BuildContext context) {

      // Corregir una vez que se invoca las lista de peliculas similares de una idmovie,
      // Puede ocurrir que no tenga ninguna lista de movie similares
      // hay que preguntar si la lista esta vacia y mostrar el cartel
      // oTra cosa por corregir que pueden venir peliculas sin fecha o el formato de fecha erroneo
      // por lo tanto hay que controlar las fechas de cada pelicula o hacer cambio en el modelo
    final size = MediaQuery.of(context).size;
  
  

  final Movie? movie = ref.watch( movieInfoProvider )[widget.movieId];

    if ( movie == null ) {
      return const Scaffold(body: Center( child: CircularProgressIndicator( strokeWidth: 2)));
    }


    return Scaffold(
      //AppBarSimilar(movie: movie),
      appBar: AppBar(
        toolbarHeight: size.height*0.06,
        elevation: 0,
        backgroundColor: const Color.fromRGBO(240, 151, 233, 1),
        title:  Text('التشابه: ${movie.originalTitle}', 
        style: const TextStyle( fontWeight: FontWeight.bold, fontSize: 20,overflow: TextOverflow.ellipsis ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FilledButton(
                     onPressed: () =>  appRouter.go('/home/0'), 
                     child: const Text('يبدأ', style: TextStyle(fontSize: 17)),
                    ),
          ),
          
             ],
      ),
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          
          SliverList(delegate: SliverChildBuilderDelegate(
            (context, index) => _MovieSimilar(movieId: movie.id.toString()),
            childCount: 1
          ))
        ],
      ),
    );
    
  }
}

class _MovieSimilar extends ConsumerWidget {

  final String movieId;

  const _MovieSimilar({required this.movieId});

  @override
  Widget build(BuildContext context,  ref) {

    final size = MediaQuery.of(context).size;
    final textStyles = Theme.of(context).textTheme;

    
    final similarByMovie = ref.watch( similarMoviesProvider );

    if ( similarByMovie[movieId] == null || similarByMovie[movieId]!.isEmpty ) {
      return Column(
        
        children: [
          const SizedBox(          
            height: 400,
            ),
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Text(
              'الفيلم ليس له مثيل',
              style: textStyles.titleLarge!.copyWith(
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      );
    
    }
    final movies = similarByMovie[movieId]!;

    return SizedBox(
      height: size.height * 0.94,
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];

           return Container(
            padding: const EdgeInsets.all(8.0),
            width: 300,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Row(
                  children: [
                    Icon( Icons.star_half_outlined, color: Colors.yellow.shade800, size: 35, ),
                    const SizedBox( width: 5 ),
                    Text( HumanFormats.number(movie.voteAverage, 1), style: textStyles.bodyLarge?.copyWith( color: Colors.yellow.shade900, fontSize: 18 )),
                    const SizedBox( width: 20 ),
                    Text('${ movie.releaseDate.year}', style: textStyles.bodyLarge?.copyWith( color: Colors.black87,fontSize: 20 )),
                    
                  ],
                ),
                      
                    
                FadeIn(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      movie.posterPath,
                      height: 360,
                      width: 300,
                      fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                        if ( loadingProgress != null ) {
                          return const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Center(child: CircularProgressIndicator(strokeWidth: 2 )),
                          );
                        }
                        return GestureDetector(
                          onTap: () => context.push('/home/0/movie/${ movie.id }'),
                          child: FadeIn(child: child),
                        );
                        
                      },
                    ),
                  ),
                ),

                // Nombre
                const SizedBox(height: 5,),

                SizedBox(
                  width: 300,
                  child: Text(movie.originalTitle, maxLines: 2,
                       style: textStyles.titleLarge  ),
                ),
                
                const SizedBox(height: 20),

              ],
            ),
          );


        },
      ),
    );
  }
}
