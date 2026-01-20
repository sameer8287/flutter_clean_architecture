import 'package:dio/dio.dart';

import '../../../../core/di/injector.dart';
import '../api/movie_client.dart';
import '../model/movie_detail_model.dart';
import '../model/movie_list_model.dart';

abstract class MovieRemoteDataSource {
  Future<MovieListModel> getNowPlaying(int page, {String? language});

  Future<MovieListModel> getTrending(int page, {String? language});

  Future<MovieDetailModel> getMovieDetail(int id, {String? language});
}

class MovieRemoteDataSourceImpl extends MovieRemoteDataSource {
  final movieClient = MovieClient(getIt<Dio>());

  @override
  Future<MovieListModel> getNowPlaying(int page, {String? language}) async {
    return await movieClient.getNowPlaying(language ?? "en-US", page);
  }

  @override
  Future<MovieListModel> getTrending(int page, {String? language}) async {
    return await movieClient.getTrending(language ?? "en-US", page);
  }

  @override
  Future<MovieDetailModel> getMovieDetail(int id, {String? language}) async {
    return await movieClient.getMovieDetail(id, language ?? "en-US");
  }
}
