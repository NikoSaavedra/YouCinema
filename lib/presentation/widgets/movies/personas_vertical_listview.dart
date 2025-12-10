
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:YouCinema/domain/entities/person.dart';
import 'package:YouCinema/infrastructure/models/moviedb/popular_response.dart';
import 'package:YouCinema/presentation/widgets/widgets.dart';


class PersonVerticalListview extends StatefulWidget {
  final List<Person> personas;
  final String? title;
  final String? subTitle;
  final VoidCallback? loadNextPage;

  const PersonVerticalListview({super.key, 
    
    required this.personas,
    this.title,
    this.subTitle,
    this.loadNextPage,
  });

  @override
  State<PersonVerticalListview> createState() => _PersonVerticalListviewState();
}

class _PersonVerticalListviewState extends State<PersonVerticalListview> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (widget.loadNextPage == null) return;

      if ((scrollController.position.pixels + 200) >=
          scrollController.position.maxScrollExtent) {
        widget.loadNextPage!();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    

    return SizedBox(
      height: 950,
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: widget.personas.length,
              scrollDirection: Axis.vertical,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return FadeInUp(
                  child: _Slide(
                    person: widget.personas[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => KnownForScreen(
                            knownForList: widget.personas[index].knownFor
                                .map((knownFor) => KnownFor.fromJson(knownFor))
                                .toList(),  person: widget.personas[index],
                                
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Person person;
  final VoidCallback onTap;

  const _Slide({
    required this.person,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:  const EdgeInsets.symmetric( vertical:10),
          child: GestureDetector(
            onTap: onTap,
            
            child: Container(
              decoration: BoxDecoration(
              border: Border.all(
              color: Colors.black87,
              width: 1.0,
              ),
              borderRadius: BorderRadius.circular(20),
                 ),
              child: Row( 
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
            
                  const SizedBox(width:15),
            
                  
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      person.profilePath,
                      fit: BoxFit.cover,
                      width: size.width * 0.3,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress != null) {
                          return const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        }
                        return FadeIn(child: child);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: (size.width - 70) * 0.7,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(person.name, style: textStyles.titleLarge),
                         
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}


 /*Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ActorDetailsScreen(actorName: person.name, actorFoto: person.profilePath),
                ),
              );*/
