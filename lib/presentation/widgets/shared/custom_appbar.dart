import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:YouCinema/domain/entities/movie.dart';
import 'package:YouCinema/presentation/delegates/search_movie_delegate.dart';
import 'package:YouCinema/presentation/providers/providers.dart';

class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context, ref) {

    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric( horizontal: 10 ),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon( Icons.slow_motion_video_outlined, color: colors.primary,size: 45, ),
              const SizedBox( width: 10 ),
              Text('اذهب للسينما', style: titleStyle.titleLarge!.copyWith(fontSize: 35)),
      
              const Spacer(),
      
              IconButton(onPressed: (){

                //Llama al Provider que trae las movies
                final searchedMovies = ref.read(searchedMoviesProvider);//Peliculas previamente buscadas
                final searchQuery = ref.read(searchQueryProvider);


                showSearch<Movie?>( // El DELEGATE es el encargado de trabajar la busqueda
                  query: searchQuery,
                  context: context, 
                  delegate: SearchMovieDelegate(
                     initialMovies : searchedMovies,
                     searchMovies: ref.read( searchedMoviesProvider.notifier ).searchMoviesByQuery
                  )
                  ).then((movie) {
                    if (movie == null) return;

                    context.push('/home/0/movie/${ movie.id }');
                  });
      
              }, 
              icon: const Icon(Icons.search, size: 35,)
              )
            ],
          ),
        ),
      )
    );
  }
}