// import 'package:flutter/cupertino.dart';
// import 'package:flutter_clean_architecture/features/movie/domain/usecase/movie_use_case.dart';
//
// class MovieViewModel extends ChangeNotifier {
//   final MovieUseCase movieUseCase;
//
//   MovieViewModel({required this.movieUseCase});
//
//   Future<void> initData() async {
//     await getNowPlaying();
//     await getTrending();
//     // await getMovieDetail();
//   }
//
//   Future<void> getNowPlaying() async {
//     int page = 1;
//     final data = await movieUseCase.getNowPlaying(page);
//   }
//
//   Future<void> getTrending() async {
//     int page = 1;
//     final data = await movieUseCase.getTrending(page);
//   }
//
//   Future<void> getMovieDetail() async {
//     int page = 0;
//     final data = await movieUseCase.getMovieDetail(page);
//   }
// }
