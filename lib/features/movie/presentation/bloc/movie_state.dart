import 'package:equatable/equatable.dart';
import '../../domain/entity/movie_detail_entity.dart';
import '../../domain/entity/movie_entity.dart'; // update path

abstract class MovieState extends Equatable {}

class MovieInitial extends MovieState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class MovieLoading extends MovieState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

class MovieLoaded extends MovieState {
  final List<MovieEntity> movies;

  MovieLoaded({required this.movies});

  @override
  List<Object?> get props => [movies];
}

class MovieDetails extends MovieState {
  final MovieDetailEntity movieDetails;

  MovieDetails({required this.movieDetails});

  @override
  List<Object?> get props => [movieDetails];
}

class MovieError extends MovieState {
  final String message;

  MovieError({required this.message});

  @override
  List<Object?> get props => [message];
}
