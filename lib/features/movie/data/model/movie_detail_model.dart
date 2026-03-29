import 'dart:convert';

import '../../domain/entity/movie_detail_entity.dart';

class MovieDetailModel extends MovieDetailEntity {
  const MovieDetailModel({
    super.adult,
    super.backdropPath,
    super.belongsToCollection,
    super.budget,
    super.genres,
    super.homepage,
    super.id,
    super.imdbId,
    super.originCountry,
    super.originalLanguage,
    super.originalTitle,
    super.overview,
    super.popularity,
    super.posterPath,
    super.productionCompanies,
    super.productionCountries,
    super.releaseDate,
    super.revenue,
    super.runtime,
    super.spokenLanguages,
    super.status,
    super.tagline,
    super.title,
    super.video,
    super.voteAverage,
    super.voteCount,
  });

  factory MovieDetailModel.fromJson(Map<String, dynamic> json, {bool fromDb = false}) {
    return MovieDetailModel(
      adult: fromDb ? json['adult'] == 1 : json['adult'],
      backdropPath: json['backdrop_path'],
      belongsToCollection: json['belongs_to_collection'] == null
          ? null
          : BelongsToCollectionModel.fromJson(
              fromDb ? jsonDecode(json['belongs_to_collection']) : json['belongs_to_collection'],
            ),
      budget: json['budget'],
      genres: (json['genres'] == null)
          ? []
          : (fromDb ? jsonDecode(json['genres']) : json['genres'])
                .map<GenreEntity>((e) => GenreModel.fromJson(e))
                .toList(),
      homepage: json['homepage'],
      id: json['id'],
      imdbId: json['imdb_id'],
      originCountry: json['origin_country'] == null
          ? []
          : List<String>.from(fromDb ? jsonDecode(json['origin_country']) : json['origin_country']),
      originalLanguage: json['original_language'],
      originalTitle: json['original_title'],
      overview: json['overview'],
      popularity: (json['popularity'] as num?)?.toDouble(),
      posterPath: json['poster_path'],
      productionCompanies: (json['production_companies'] == null)
          ? []
          : (fromDb ? jsonDecode(json['production_companies']) : json['production_companies'])
                .map<ProductionCompanyEntity>((e) => ProductionCompanyModel.fromJson(e))
                .toList(),
      productionCountries: (json['production_countries'] == null)
          ? []
          : (fromDb ? jsonDecode(json['production_countries']) : json['production_countries'])
                .map<ProductionCountryEntity>((e) => ProductionCountryModel.fromJson(e))
                .toList(),
      releaseDate: json['release_date'] == null ? null : DateTime.tryParse(json['release_date']),
      revenue: json['revenue'],
      runtime: json['runtime'],
      spokenLanguages: (json['spoken_languages'] == null)
          ? []
          : (fromDb ? jsonDecode(json['spoken_languages']) : json['spoken_languages'])
                .map<SpokenLanguageEntity>((e) => SpokenLanguageModel.fromJson(e))
                .toList(),
      status: json['status'],
      tagline: json['tagline'],
      title: json['title'],
      video: fromDb ? json['video'] == 1 : json['video'],
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      voteCount: json['vote_count'],
    );
  }

  Map<String, dynamic> toJson({bool toDb = false}) {
    return {
      'adult': toDb ? (adult == true ? 1 : 0) : adult,
      'backdrop_path': backdropPath,
      'belongs_to_collection': toDb
          ? jsonEncode((belongsToCollection as BelongsToCollectionModel?)?.toJson())
          : (belongsToCollection as BelongsToCollectionModel?)?.toJson(),
      'budget': budget,
      'genres': toDb
          ? jsonEncode(genres?.map((e) => (e as GenreModel).toJson()).toList() ?? [])
          : genres?.map((e) => (e as GenreModel).toJson()).toList() ?? [],
      'homepage': homepage,
      'id': id,
      'imdb_id': imdbId,
      'origin_country': toDb ? jsonEncode(originCountry ?? []) : originCountry,
      'original_language': originalLanguage,
      'original_title': originalTitle,
      'overview': overview,
      'popularity': popularity,
      'poster_path': posterPath,
      'production_companies': toDb
          ? jsonEncode(productionCompanies?.map((e) => (e as ProductionCompanyModel).toJson()).toList() ?? [])
          : productionCompanies?.map((e) => (e as ProductionCompanyModel).toJson()).toList() ?? [],
      'production_countries': toDb
          ? jsonEncode(productionCountries?.map((e) => (e as ProductionCountryModel).toJson()).toList() ?? [])
          : productionCountries?.map((e) => (e as ProductionCountryModel).toJson()).toList() ?? [],
      'release_date': releaseDate?.toIso8601String(),
      'revenue': revenue,
      'runtime': runtime,
      'spoken_languages': toDb
          ? jsonEncode(spokenLanguages?.map((e) => (e as SpokenLanguageModel).toJson()).toList() ?? [])
          : spokenLanguages?.map((e) => (e as SpokenLanguageModel).toJson()).toList() ?? [],
      'status': status,
      'tagline': tagline,
      'title': title,
      'video': toDb ? (video == true ? 1 : 0) : video,
      'vote_average': voteAverage,
      'vote_count': voteCount,
    };
  }
}

class ProductionCompanyModel extends ProductionCompanyEntity {
  const ProductionCompanyModel({super.id, super.logoPath, super.name, super.originCountry});

  factory ProductionCompanyModel.fromJson(Map<String, dynamic> json) {
    return ProductionCompanyModel(
      id: json['id'],
      logoPath: json['logo_path'],
      name: json['name'],
      originCountry: json['origin_country'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'logo_path': logoPath, 'name': name, 'origin_country': originCountry};
  }
}

class BelongsToCollectionModel extends BelongsToCollectionEntity {
  const BelongsToCollectionModel({super.id, super.name, super.posterPath, super.backdropPath});

  factory BelongsToCollectionModel.fromJson(Map<String, dynamic> json) {
    return BelongsToCollectionModel(
      id: json['id'],
      name: json['name'],
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'poster_path': posterPath, 'backdrop_path': backdropPath};
  }
}

class SpokenLanguageModel extends SpokenLanguageEntity {
  const SpokenLanguageModel({super.englishName, super.iso6391, super.name});

  factory SpokenLanguageModel.fromJson(Map<String, dynamic> json) {
    return SpokenLanguageModel(englishName: json['english_name'], iso6391: json['iso_639_1'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'english_name': englishName, 'iso_639_1': iso6391, 'name': name};
  }
}

class ProductionCountryModel extends ProductionCountryEntity {
  const ProductionCountryModel({super.iso31661, super.name});

  factory ProductionCountryModel.fromJson(Map<String, dynamic> json) {
    return ProductionCountryModel(iso31661: json['iso_3166_1'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'iso_3166_1': iso31661, 'name': name};
  }
}
