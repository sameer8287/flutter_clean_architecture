import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import '../model/movie_detail_model.dart';
import '../model/movie_list_model.dart';

part 'movie_client.g.dart';


@RestApi()
abstract class MovieClient {
  factory MovieClient(Dio dio, {String? baseUrl, ParseErrorLogger? errorLogger}) = _MovieClient;

  @GET('/movie/now_playing')
  Future<MovieListModel> getNowPlaying(@Query('language') String language, @Query('page') int page);

  @GET('/trending/movie/day')
  Future<MovieListModel> getTrending(@Query('language') String language, @Query('page') int page);

  @GET('/movie/{id}')
  Future<MovieDetailModel> getMovieDetail(@Path('id') int id, @Query('language') String language);
}
