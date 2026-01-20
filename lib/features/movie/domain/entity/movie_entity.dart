import 'package:equatable/equatable.dart';

class MovieEntity extends Equatable {
  final bool adult;
  final String backdropPath;
  final int id;
  final String title;
  final String originalTitle;
  final String overview;
  final String posterPath;
  final List<int> genreIds;
  final double popularity;
  final DateTime? releaseDate;
  final bool video;
  final double voteAverage;
  final int voteCount;

  const MovieEntity({
    required this.adult,
    required this.backdropPath,
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview,
    required this.posterPath,
    required this.genreIds,
    required this.popularity,
    required this.releaseDate,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  @override
  List<Object?> get props => [
    adult,
    backdropPath,
    id,
    title,
    originalTitle,
    overview,
    posterPath,
    genreIds,
    popularity,
    releaseDate,
    video,
    voteAverage,
    voteCount,
  ];
}
