import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/core/utiles/app_logger.dart';
import 'package:flutter_clean_architecture/features/movie/data/model/movie_detail_model.dart';
import 'package:flutter_clean_architecture/features/movie/data/model/movie_list_model.dart';
import 'package:flutter_clean_architecture/features/movie/domain/repository/movie_repository.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/utiles/dio_exception_handler.dart';
import '../../domain/usecase/movie_use_case.dart';
import '../api/movie_client.dart';

class MovieRepositoryImpl extends MovieRepository {
  final MovieClient movieClient;

  MovieRepositoryImpl({required this.movieClient});

  @override
  EitherMovieData<MovieListModel> getNowPlaying(int page, {String? language}) async {
    String? error;
    try {
      final data = await movieClient.getNowPlaying(language ?? "en-US", page);
      return Either.right(data);
    } on DioException catch (e, stackTrace) {
      AppLogger.e(e.toString());
      AppLogger.e(stackTrace.toString());
      error = DioExceptionHandler.handleException(e);
    } catch (e, stackTrace) {
      AppLogger.e(e.toString());
      AppLogger.e(stackTrace.toString());
    }
    return Either.left(error ?? "Something went wrong");
  }

  @override
  EitherMovieData<MovieListModel> getTrending(int page, {String? language}) async {
    String? error;
    try {
      final data = await movieClient.getTrending(language ?? "en-US", page);
      return Either.right(data);
    } on DioException catch (e, stackTrace) {
      AppLogger.e(e.toString());
      AppLogger.e(stackTrace.toString());
      error = DioExceptionHandler.handleException(e);
    } catch (e, stackTrace) {
      AppLogger.e(e.toString());
      AppLogger.e(stackTrace.toString());
    }
    return Either.left(error ?? "Something went wrong");
  }

  @override
  EitherMovieData<MovieDetailModel> getMovieDetail(int id, {String? language}) async {
    String? error;
    try {
      final data = await movieClient.getMovieDetail(id, language ?? "en-US");
      return Either.right(data);
    } on DioException catch (e, stackTrace) {
      AppLogger.e(stackTrace.toString());
      AppLogger.e(DioExceptionHandler.handleException(e));
    } catch (e, stackTrace) {
      AppLogger.e(e.toString());
      AppLogger.e(stackTrace.toString());
    }
    return Either.left(error ?? "Something went wrong");
  }
}
