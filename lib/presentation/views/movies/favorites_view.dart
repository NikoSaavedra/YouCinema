import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:YouCinema/presentation/providers/providers.dart';
import 'package:YouCinema/presentation/widgets/widgets.dart';



class FavoritesView extends ConsumerStatefulWidget {
  const FavoritesView({super.key});

  @override
  FavoritesViewState createState() => FavoritesViewState();
}

class FavoritesViewState extends ConsumerState<FavoritesView>  {

  bool isLastPage = false;
  bool isLoading = false;

@override
  void initState() {
    super.initState();
   
    loadNextPage();//Carga las peliculas

  }

  void loadNextPage() async {
    
    if ( isLoading || isLastPage ) return;
    isLoading = true;

    final movies = await ref.read(favoriteMoviesProvider.notifier).loadNextPage();
    isLoading = false;

    if ( movies.isEmpty ) { //movies.isEmpty
      isLastPage = true;
    }

  }

  @override
  Widget build(BuildContext context) {

   //Como traemos un diccionario de movies, entonces para obtener las movies
   //convertimos el diccionario en una lista trayendo los valores
   final favoriteMovies = ref.watch(favoriteMoviesProvider).values.toList();

   if ( favoriteMovies.isEmpty ) {

      final colors = Theme.of(context).colorScheme;
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border_sharp, size: 60, color: colors.primaryContainer),
            const Text( 'ليس لديك أفلام مفضلة', style: TextStyle( fontSize: 20, color: Colors.black45 ),),

            const SizedBox( height: 20),
            FilledButton.tonal(
              onPressed: () => context.go('/home/0'), 
              child: const Text('بدء البحث')
              )
          ],
        ) 
      );



   }



    return Scaffold(
      body: MovieMasonry(
        loadNextPage: loadNextPage,
        movies: favoriteMovies,
        
        )
    );
  }
}