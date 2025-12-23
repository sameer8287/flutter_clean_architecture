import 'package:flutter_clean_architecture/features/movie/domain/repository/movie_repository.dart';

import '../../data/model/movie_detail_model.dart';
import '../../data/model/movie_list_model.dart';

class MovieUseCase {
  final MovieRepository movieRepository;

  MovieUseCase({required this.movieRepository});

  Future<MovieListModel?> getNowPlaying(int page, {String? language}) async {
    return await movieRepository.getNowPlaying(page, language: language);
  }

  Future<MovieListModel?> getTrending(int page, {String? language}) async {
    return await movieRepository.getTrending(page, language: language);
  }

  Future<MovieDetailModel?> getMovieDetail(int id, {String? language}) async {
    return await movieRepository.getMovieDetail(id, language: language);
  }
}
