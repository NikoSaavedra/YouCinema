
class Person {
    final bool adult;
    final int gender;
    final int id;
    final List<Map<String, dynamic>> knownFor;
    
    final String name;
    final double popularity;
    final String profilePath;

    Person({
        required this.adult,
        required this.gender,
        required this.id,
        required this.knownFor,
        
        required this.name,
        required this.popularity,
        required this.profilePath,
    });

}

