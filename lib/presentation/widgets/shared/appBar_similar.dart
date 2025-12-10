import 'package:flutter/material.dart';
import 'package:YouCinema/domain/entities/movie.dart';

class AppBarSimilar extends StatelessWidget {

  final Movie movie;

  const AppBarSimilar({super.key, 
    required this.movie
  });
  
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric( horizontal: 10 ),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Icon( Icons.movie_outlined, color: colors.primary ),
              const SizedBox( width: 5 ),
              Text(movie.title, style: titleStyle ),
      
              const Spacer(),
      
              IconButton(onPressed: (){
      
              }, 
              icon: const Icon(Icons.local_movies_outlined)
              )
            ],
          ),
        ),
      )
    );
    
  }
  }
