import 'package:flutter_clean_architecture/features/movie/domain/entity/movie_entity.dart';

class MovieModel extends MovieEntity {
  const MovieModel({
    required super.adult,
    required super.backdropPath,
    required super.id,
    required super.title,
    required super.originalTitle,
    required super.overview,
    required super.posterPath,
    required super.genreIds,
    required super.popularity,
    required super.releaseDate,
    required super.video,
    required super.voteAverage,
    required super.voteCount,
  });

  /// ✅ fromJson
  factory MovieModel.fromJson(Map<String, dynamic> json, {bool fromDb = false}) {
    return MovieModel(
      adult: fromDb ? (json["adult"] == 1) : (json["adult"] ?? false),
      backdropPath: json["backdrop_path"] ?? "",
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      originalTitle: json["original_title"] ?? "",
      overview: json["overview"] ?? "",
      posterPath: json["poster_path"] ?? "",
      genreIds: json["genre_ids"] == null
          ? []
          : fromDb
          ? List<int>.from(json["genre_ids"])
          : List<int>.from(json["genre_ids"].map((x) => x)),
      popularity: (json["popularity"] ?? 0).toDouble(),
      releaseDate: json["release_date"] == null
          ? null
          : DateTime.tryParse(json["release_date"]),
      video: fromDb ? (json["video"] == 1) : (json["video"] ?? false),
      voteAverage: (json["vote_average"] ?? 0).toDouble(),
      voteCount: json["vote_count"] ?? 0,
    );
  }

  /// ✅ toJson
  Map<String, dynamic> toJson({bool toDb = false}) {
    return {
      "adult": toDb ? (adult == true ? 1 : 0) : adult,
      "backdrop_path": backdropPath,
      "id": id,
      "title": title,
      "original_title": originalTitle,
      "overview": overview,
      "poster_path": posterPath,
      "genre_ids": genreIds,
      "popularity": popularity,
      "release_date": releaseDate == null
          ? null
          : "${releaseDate!.year.toString().padLeft(4, '0')}-${releaseDate!.month.toString().padLeft(2, '0')}-${releaseDate!.day.toString().padLeft(2, '0')}",
      "video": toDb ? (video == true ? 1 : 0) : video,
      "vote_average": voteAverage,
      "vote_count": voteCount,
    };
  }

  /// ✅ copyWith
  MovieModel copyWith({
    bool? adult,
    String? backdropPath,
    int? id,
    String? title,
    String? originalTitle,
    String? overview,
    String? posterPath,
    List<int>? genreIds,
    double? popularity,
    DateTime? releaseDate,
    bool? video,
    double? voteAverage,
    int? voteCount,
  }) {
    return MovieModel(
      adult: adult ?? this.adult,
      backdropPath: backdropPath ?? this.backdropPath,
      id: id ?? this.id,
      title: title ?? this.title,
      originalTitle: originalTitle ?? this.originalTitle,
      overview: overview ?? this.overview,
      posterPath: posterPath ?? this.posterPath,
      genreIds: genreIds ?? this.genreIds,
      popularity: popularity ?? this.popularity,
      releaseDate: releaseDate ?? this.releaseDate,
      video: video ?? this.video,
      voteAverage: voteAverage ?? this.voteAverage,
      voteCount: voteCount ?? this.voteCount,
    );
  }
}
