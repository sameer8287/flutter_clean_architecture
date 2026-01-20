import 'package:equatable/equatable.dart';
import 'movie_entity.dart';

class MovieListEntity extends Equatable {
  final int page;
  final List<MovieEntity> results;
  final int totalPages;
  final int totalResults;

  const MovieListEntity({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  @override
  List<Object?> get props => [page, results, totalPages, totalResults];
}
