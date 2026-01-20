import 'package:equatable/equatable.dart';

abstract class MovieEvents extends Equatable {}

class GetNowPlaying extends MovieEvents {
  final int page;
  final String? language;

  GetNowPlaying({required this.page, this.language});

  @override
  List<Object?> get props => [page, language];
}

class GetTrending extends MovieEvents {
  final int page;
  final String? language;

  GetTrending({required this.page, this.language});

  @override
  List<Object?> get props => [page, language];
}

class GetMovieDetail extends MovieEvents {
  final int id;
  final String? language;

  GetMovieDetail({required this.id, this.language});

  @override
  List<Object?> get props => [id, language];
}
