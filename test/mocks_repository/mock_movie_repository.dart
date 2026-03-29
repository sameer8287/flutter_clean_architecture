import 'package:flutter_clean_architecture/features/movie/data/model/movie_detail_model.dart';
import 'package:flutter_clean_architecture/features/movie/data/model/movie_list_model.dart';
import 'package:flutter_clean_architecture/features/movie/domain/repository/movie_repository.dart';
import 'package:flutter_clean_architecture/features/movie/domain/usecase/movie_use_case.dart';

class MockMovieRepository extends MovieRepository {
  @override
  EitherMovieData<MovieDetailModel> getMovieDetail(int id, {String? language}) {
    // TODO: implement getMovieDetail
    throw UnimplementedError();
  }

  @override
  EitherMovieData<MovieListModel> getNowPlaying(int page, {String? language}) {
    // TODO: implement getNowPlaying
    throw UnimplementedError();
  }

  @override
  EitherMovieData<MovieListModel> getTrending(int page, {String? language}) {
    // TODO: implement getTrending
    throw UnimplementedError();
  }
}
