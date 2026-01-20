// // To parse this JSON data, do
// //
// //     final movieListModel = movieListModelFromJson(jsonString);
//
// import 'dart:convert';
//
// import 'package:flutter_clean_architecture/features/movie/domain/entity/movie_list_entity.dart';
//
// MovieListModel movieListModelFromJson(String str) => MovieListModel.fromJson(json.decode(str));
//
// String movieListModelToJson(MovieListModel data) => json.encode(data.toJson());
//
// class MovieListModel extends MovieListEntity {
//
//   MovieListModel({this.page, this.results, this.totalPages, this.totalResults});
//
//   MovieListModel copyWith({int? page, List<Result>? results, int? totalPages, int? totalResults}) => MovieListModel(
//     page: page ?? this.page,
//     results: results ?? this.results,
//     totalPages: totalPages ?? this.totalPages,
//     totalResults: totalResults ?? this.totalResults,
//   );
//
//   factory MovieListModel.fromJson(Map<String, dynamic> json) => MovieListModel(
//     page: json["page"],
//     results: json["results"] == null ? [] : List<Result>.from(json["results"]!.map((x) => Result.fromJson(x))),
//     totalPages: json["total_pages"],
//     totalResults: json["total_results"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "page": page,
//     "results": results == null ? [] : List<dynamic>.from(results!.map((x) => x.toJson())),
//     "total_pages": totalPages,
//     "total_results": totalResults,
//   };
// }
//
//
// enum MediaType { MOVIE }
//
// final mediaTypeValues = EnumValues({"movie": MediaType.MOVIE});
//
// enum OriginalLanguage { EN, JA }
//
// final originalLanguageValues = EnumValues({"en": OriginalLanguage.EN, "ja": OriginalLanguage.JA});
//
// class EnumValues<T> {
//   Map<String, T> map;
//   late Map<T, String> reverseMap;
//
//   EnumValues(this.map);
//
//   Map<T, String> get reverse {
//     reverseMap = map.map((k, v) => MapEntry(v, k));
//     return reverseMap;
//   }
// }

import '../../domain/entity/movie_list_entity.dart';
import 'movie_model.dart';

class MovieListModel extends MovieListEntity {
  final int? pageModel;
  final List<MovieModel>? resultsModel;
  final int? totalPagesModel;
  final int? totalResultsModel;

  MovieListModel({
    this.pageModel,
    this.resultsModel,
    this.totalPagesModel,
    this.totalResultsModel,
  }) : super(
    page: pageModel ?? 0,
    results: resultsModel ?? [],
    totalPages: totalPagesModel ?? 0,
    totalResults: totalResultsModel ?? 0,
  );

  factory MovieListModel.fromJson(Map<String, dynamic> json) => MovieListModel(
    pageModel: json["page"],
    resultsModel: json["results"] == null
        ? []
        : List<MovieModel>.from(
      json["results"].map((x) => MovieModel.fromJson(x)),
    ),
    totalPagesModel: json["total_pages"],
    totalResultsModel: json["total_results"],
  );

  Map<String, dynamic> toJson() => {
    "page": pageModel,
    "results": resultsModel == null
        ? []
        : List<dynamic>.from(resultsModel!.map((x) => x.toJson())),
    "total_pages": totalPagesModel,
    "total_results": totalResultsModel,
  };
}
