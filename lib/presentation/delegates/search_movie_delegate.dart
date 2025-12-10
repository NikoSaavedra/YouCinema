

import 'dart:async';

import 'package:animate_do/animate_do.dart';

import 'package:flutter/material.dart';
import 'package:YouCinema/config/helpers/human_formats.dart';
import 'package:translator/translator.dart';

import '../../domain/entities/movie.dart';


typedef SearchMoviesCallback = Future<List<Movie>> Function( String query);


class SearchMovieDelegate extends SearchDelegate<Movie?> {

  final SearchMoviesCallback searchMovies;
  //Se hace para no haya muchas peticiones
  // Para tener multiples LISTENER

  List<Movie> initialMovies;//La lista se va a poder cambiar

  StreamController<List<Movie>> debouncedMovies = StreamController.broadcast();
  StreamController<bool> isLoadingStream = StreamController.broadcast();
  
  
  Timer? _debounceTimer;

  SearchMovieDelegate( {
    required this.searchMovies,
    required this.initialMovies,
    });

  void clearStream(){ //Limpia una vez que sale del buscador
    debouncedMovies.close();
  }
  
  //Funcion encargada para emitir el nuevo resultado de las peliculas
  void _onQueryChanged( String query) {
     isLoadingStream.add(true); // trae el valor, para empezar a girar el icono

    if ( _debounceTimer?.isActive ?? false ) _debounceTimer!.cancel();
    // Si está activo es True, entonces lo voy a limpiar
    // La idea es que a medida que voy escribiendo no hace peticiones, o sea 
    // que se espera un tiempo para realiza la peticion, cunado se deja de escribir

    _debounceTimer = Timer(const Duration( milliseconds: 500), () async {
         
       /* if (query.isEmpty){
          debouncedMovies.add([]);
          return;
        }*/
        
        final movies = await searchMovies(query);
        initialMovies= movies;
        debouncedMovies.add(movies);
        
        isLoadingStream.add(false); //para de girar el icono
    });
 
  }


  Widget buildResultsAndSuggestions() {
    return StreamBuilder(  //Se construye en tiempo de ejecucion
      initialData: initialMovies,//Cuando se aprieta Enter mantiene el estado de la ultima busqueda
      stream: debouncedMovies.stream,
      builder: (context,snapshot) {
      // si tiene data devuelve una lista de movie, por el contrario una lista vacia 
        final movies = snapshot.data ?? [];

        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) => _MovieItem(
            movie:movies[index],
            onMovieSelected : (context, movie) {
              clearStream();
              close(context, movie);
            }
      
            ),
          
          );
        },
      );
  }

  
  @override
  String get searchFieldLabel => 'بحث في الأفلام';
  
  
  @override //Para borra el contenido
  List<Widget>? buildActions(BuildContext context) {
    return  [  

      StreamBuilder(
        initialData: false,
        stream: isLoadingStream.stream,
        builder: (context, snapshot) {
           if( snapshot.data ?? false) {//snapshot.data=true tiene datos, está escribiendo
            return SpinPerfect(
                duration: const Duration(seconds: 20),
                spins: 10, //vueltas
                child: IconButton(
                  onPressed: () => query = '', 
                  icon: const Icon(Icons.refresh_rounded)
                  ),
              );
             }
            return FadeIn(// dejó de escribir y hace la busqueda
                animate: query.isNotEmpty,
                duration: const Duration(milliseconds: 200),
                child: IconButton(
                  onPressed: () => query = '', 
                  icon: const Icon(Icons.clear_rounded)
                  ),
              );
            }
        )
    ];
  }

  @override //Para salir de la busqueda
  Widget? buildLeading(BuildContext context) {

    return IconButton(
      
      onPressed: () {
            clearStream();
            close(context, null); 
            },
            icon: const Icon(Icons.arrow_back_ios_new_rounded)
          );
  }

  @override
  Widget buildResults(BuildContext context) {
     
     return buildResultsAndSuggestions();
  
  }

  @override
  Widget buildSuggestions(BuildContext context) {
   
   // Siempre cuando se presione una tecla siempre se estará
   // emitiendo la funcion onQueryChanged
    _onQueryChanged(query);
    
    return buildResultsAndSuggestions();
    
  }

}

class _MovieItem  extends StatelessWidget{

  final Movie movie;
  final Function onMovieSelected; // declaro una funcion 

  const _MovieItem({
    required this.movie, 
    required this.onMovieSelected
    });
  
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


  @override
  Widget build(BuildContext context) {

    final textStyles = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () {
        onMovieSelected(context,movie);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
    
           //Imagen
             SizedBox(
              width: size.width * 0.2,
              child: 
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      movie.posterPath,
                      loadingBuilder : ((context, child, loadingProgress) => 
                      FadeIn(child: child))
                      ),                 
                      )
                    ),
    
           const SizedBox (width: 10 ),
    
           //descripcion

            FutureBuilder<String>(
                future: _translateOverview(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return SizedBox(
            width: size.width * 0.7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(movie.originalTitle, style: textStyles.titleMedium),
    
                (movie.overview.length > 100)
                ? Text( snapshot.data ?? '${ movie.overview.substring(0,100)}...')
                : Text( snapshot.data ?? movie.overview),
     
                Row(
                  children: [
                    Icon(Icons.star_half_rounded, color:Colors.yellow.shade800),
                    const SizedBox(width: 5,),
                    Text(
                      HumanFormats.number(movie.voteAverage, 1),
                      style: textStyles.bodyMedium!.copyWith(color: Colors.yellow.shade900)
                    ),
                  ],
                )
    
    
              ],
    
            ),);
                  } else {
                    return const CircularProgressIndicator(); // Muestra un indicador de carga mientras se traduce
                  }
                },
              ),
    
           /*SizedBox(
            width: size.width * 0.7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(movie.title, style: textStyles.titleMedium),
    
                (movie.overview.length > 100)
                ? Text('${movie.overview.substring(0,100)}...')
                : Text( movie.overview),
     
                Row(
                  children: [
                    Icon(Icons.star_half_rounded, color:Colors.yellow.shade800),
                    const SizedBox(width: 5,),
                    Text(
                      HumanFormats.number(movie.voteAverage, 1),
                      style: textStyles.bodyMedium!.copyWith(color: Colors.yellow.shade900)
                    ),
                  ],
                )
    
    
              ],
    
            ),)*/
    
    
    
    
    
          ],
        ),
        
        
        
        ),
    );
    
  }




}