// To parse this JSON data, do
//
//     final personPopular = personPopularFromJson(jsonString);

import 'dart:convert';

PersonPopular personPopularFromJson(String str) => PersonPopular.fromJson(json.decode(str));

String personPopularToJson(PersonPopular data) => json.encode(data.toJson());

class PersonPopular {
    final int page;
    final List<ResultPerson> results;
    final int totalPages;
    final int totalResults;

    PersonPopular({
        required this.page,
        required this.results,
        required this.totalPages,
        required this.totalResults,
    });

    factory PersonPopular.fromJson(Map<String, dynamic> json) => PersonPopular(
        page: json["page"],
        results: List<ResultPerson>.from(json["results"].map((x) => ResultPerson.fromJson(x))),
        totalPages: json["total_pages"],
        totalResults: json["total_results"],
    );

    Map<String, dynamic> toJson() => {
        "page": page,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
        "total_pages": totalPages,
        "total_results": totalResults,
    };
}

class ResultPerson {
    final bool adult;
    final int gender;
    final int id;
    final List<KnownFor> knownFor;
    
    final String name;
    final double popularity;
    final String profilePath;

    ResultPerson({
        required this.adult,
        required this.gender,
        required this.id,
        required this.knownFor,
    
        required this.name,
        required this.popularity,
        required this.profilePath,
    });

    factory ResultPerson.fromJson(Map<String, dynamic> json) => ResultPerson(
        adult: json["adult"],
        gender: json["gender"],
        id: json["id"],
        knownFor: List<KnownFor>.from(json["known_for"].map((x) => KnownFor.fromJson(x))),
       
        name: json["name"],
        popularity: json["popularity"]?.toDouble(),
        profilePath: json["profile_path"] ?? '',
    );

    Map<String, dynamic> toJson() => {
        "adult": adult,
        "gender": gender,
        "id": id,
        "known_for": List<dynamic>.from(knownFor.map((x) => x.toJson())),
        
        "name": name,
        "popularity": popularity,
        "profile_path": profilePath,
    };
}

class KnownFor {
    final bool? adult;
    final String backdropPath;
    final List<int> genreIds;
    final int id;
  
   
    final String? originalTitle;
    final String overview;
    final String posterPath;
    final DateTime? releaseDate;
    final String? title;
    final bool? video;
    final double voteAverage;
    final int voteCount;
    final DateTime? firstAirDate;
    final String? name;
    final List<String>? originCountry;
    final String? originalName;

    KnownFor({
        this.adult,
        required this.backdropPath,
        required this.genreIds,
        required this.id,
     
        
        this.originalTitle,
        required this.overview,
        required this.posterPath,
        this.releaseDate,
        this.title,
        this.video,
        required this.voteAverage,
        required this.voteCount,
        this.firstAirDate,
        this.name,
        this.originCountry,
        this.originalName,
    });

    factory KnownFor.fromJson(Map<String, dynamic> json) => KnownFor(
        adult: json["adult"],
        backdropPath: json["backdrop_path"] ?? '',
        genreIds: List<int>.from(json["genre_ids"].map((x) => x)),
        id: json["id"],
        
        originalTitle: json["original_title"],
        overview: json["overview"],
        posterPath: json["poster_path"] ?? '',
        releaseDate: json["release_date"] == null ? null : DateTime.parse(json["release_date"]),
        title: json["title"],
        video: json["video"],
        voteAverage: json["vote_average"]?.toDouble(),
        voteCount: json["vote_count"],
        firstAirDate: json["first_air_date"] == null ? null : DateTime.parse(json["first_air_date"]),
        name: json["name"],
        originCountry: json["origin_country"] == null ? [] : List<String>.from(json["origin_country"]!.map((x) => x)),
        originalName: json["original_name"],
    );

    Map<String, dynamic> toJson() => {
        "adult": adult,
        "backdrop_path": (backdropPath != '') 
        ? 'https://image.tmdb.org/t/p/w500$backdropPath'
        : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
        "genre_ids": List<dynamic>.from(genreIds.map((x) => x)),
        "id": id,
        
        "original_title": originalTitle,
        "overview": overview,
        "poster_path": (posterPath != '')
        ? 'https://image.tmdb.org/t/p/w500$posterPath'
        : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
        
        "release_date": (releaseDate != null)
         ? "${releaseDate!.year.toString().padLeft(4, '0')}-${releaseDate!.month.toString().padLeft(2, '0')}-${releaseDate!.day.toString().padLeft(2, '0')}"
         : null,
        "title": title,
        "video": video,
        "vote_average": voteAverage,
        "vote_count": voteCount,
        "first_air_date": ( firstAirDate != null)
         ? "${firstAirDate!.year.toString().padLeft(4, '0')}-${firstAirDate!.month.toString().padLeft(2, '0')}-${firstAirDate!.day.toString().padLeft(2, '0')}"
         : null,
        "name": name,
        "origin_country": originCountry == null ? [] : List<dynamic>.from(originCountry!.map((x) => x)),
        "original_name": originalName,
    };
}




