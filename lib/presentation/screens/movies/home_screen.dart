import 'package:flutter/material.dart';
import 'package:YouCinema/presentation/views/movies/person_view.dart';
import 'package:YouCinema/presentation/views/views.dart';
import 'package:YouCinema/presentation/widgets/widgets.dart';


class HomeScreen extends StatelessWidget {

  static const name = 'home-screen';
  final int pageIndex;

  const HomeScreen({
    super.key, 
    required this.pageIndex
    });

  final viewRoutes = const <Widget>[
     HomeView(),
     PersonView(), //Lista de Actores o Personas
     FavoritesView(),

  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      // Widget que sirve para mantener el estado
      body: IndexedStack(
        index: pageIndex,
        children: viewRoutes,
      ),
      bottomNavigationBar: CustomBottomNavigation(currentIndex: pageIndex),
    );
  }
}

