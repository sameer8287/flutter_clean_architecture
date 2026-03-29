// import 'package:bloc_test/bloc_test.dart';
// import 'package:flutter_clean_architecture/features/movie/domain/usecase/movie_use_case.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:fpdart/fpdart.dart';
// import 'package:mocktail/mocktail.dart';
//
// import 'package:flutter_clean_architecture/features/movie/presentation/bloc/movie_bloc.dart';
// import 'package:flutter_clean_architecture/features/movie/presentation/bloc/movie_event.dart';
// import 'package:flutter_clean_architecture/features/movie/presentation/bloc/movie_state.dart';
// import 'package:flutter_clean_architecture/features/movie/data/model/movie_list_model.dart';
//
// // import 'mocks/mock_movie_usecase.dart';
//
// void main() {
//   late MovieBloc movieBloc;
//   late MovieUseCase movieUseCase;
//
//   setUp(() {
//     movieUseCase = MovieUseCase(movieRepository: movieRepository);
//     movieBloc = MovieBloc(movieUseCase: movieUseCase);
//   });
//
//   tearDown(() {
//     movieBloc.close();
//   });
//
//   test('initial state should be MovieInitial', () {
//     expect(movieBloc.state, MovieInitial());
//   });
//
//   blocTest<MovieBloc, MovieState>(
//     'emits [MovieLoading, MovieLoaded] when GetTrending succeeds',
//     build: () {
//       when(() => movieUseCase.getTrending(1, language: 'en-US')).thenAnswer(
//         (_) async => Right(MovieListModel(pageModel: 1, resultsModel: [], totalPagesModel: 1, totalResultsModel: 0)),
//       );
//       return movieBloc;
//     },
//     act: (bloc) => bloc.add(GetTrending(page: 1, language: 'en-US')),
//     expect: () => [MovieLoading(), isA<MovieLoaded>()],
//   );
//
//   blocTest<MovieBloc, MovieState>(
//     'emits [MovieLoading, MovieError] when GetTrending fails',
//     build: () {
//       when(
//         () => movieUseCase.getTrending(1, language: 'en-US'),
//       ).thenAnswer((_) async => const Left('Network Error'));
//       return movieBloc;
//     },
//     act: (bloc) => bloc.add(GetTrending(page: 1, language: 'en-US')),
//     expect: () => [MovieLoading(), isA<MovieError>()],
//   );
// }
