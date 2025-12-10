import 'package:YouCinema/ads/banner_publicidad.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:YouCinema/presentation/providers/providers.dart';
import 'package:YouCinema/presentation/widgets/movies/personas_vertical_listview.dart';

class PersonView extends ConsumerStatefulWidget {
  const PersonView({super.key});

  @override
  PersonViewState createState() => PersonViewState();
}

class PersonViewState extends ConsumerState<PersonView> {


 @override
  void initState() {
    
    super.initState();
    ref.read(personPopularProvider.notifier).loadNextPage();
  }

  @override
  Widget build(BuildContext context) {
 
  final personPopular = ref.watch(personPopularProvider);


    return Stack(
      children: [CustomScrollView(
        slivers: [
    
            const SliverAppBar(
            pinned: true,
            backgroundColor: Colors.blue,
            floating: true,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text('أفضل الممثلين والممثلات', style: TextStyle(fontSize: 23, fontWeight: FontWeight.normal))
            ),
          ),
    
          SliverList(delegate: SliverChildBuilderDelegate(
            (context, index) {
                return Column(
                    children: [
                      PersonVerticalListview(
                        personas: personPopular,
                        loadNextPage: () => ref.read(personPopularProvider.notifier).loadNextPage(),
    
                      ),
    
    
                  ]
                );
    
              },
              childCount: 1
            )
          ),
           
        ]
      ),
      const BannerPublicidad(),
      ],
    );
  }
}