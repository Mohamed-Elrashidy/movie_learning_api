/// ****************** FILE INFO ******************
/// File Name: movie_model.dart
/// Purpose: Data model for individual movie from TMDB API
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

/// Function Name: MovieModel
///
/// Purpose: Represents a single movie entity from the API response
///
/// Parameters:
/// - adult: Whether the movie is adult content
/// - backdropPath: Path to backdrop image
/// - genreIds: List of genre IDs
/// - id: Movie ID
/// - originalLanguage: Original language code
/// - originalTitle: Original title
/// - overview: Movie description
/// - popularity: Popularity score
/// - posterPath: Path to poster image
/// - releaseDate: Release date
/// - title: Movie title
/// - video: Whether it has video
/// - voteAverage: Average vote rating
/// - voteCount: Total vote count
///
/// Returns: MovieModel instance
class MovieModel {
  final bool adult;
  final String? backdropPath;
  final List<int> genreIds;
  final int id;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String? posterPath;
  final String releaseDate;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;

  MovieModel({
    required this.adult,
    this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  /// Function Name: fromJson
  ///
  /// Purpose: Create MovieModel instance from JSON map
  ///
  /// Parameters:
  /// - json: Map<String, dynamic> from API response
  ///
  /// Returns: MovieModel
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      adult: json['adult'] ?? false,
      backdropPath: json['backdrop_path'],
      genreIds: List<int>.from(json['genre_ids'] ?? []),
      id: json['id'],
      originalLanguage: json['original_language'] ?? '',
      originalTitle: json['original_title'] ?? '',
      overview: json['overview'] ?? '',
      popularity: (json['popularity'] ?? 0).toDouble(),
      posterPath: json['poster_path'],
      releaseDate: json['release_date'] ?? '',
      title: json['title'] ?? '',
      video: json['video'] ?? false,
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      voteCount: json['vote_count'] ?? 0,
    );
  }

  /// Function Name: toJson
  ///
  /// Purpose: Convert MovieModel instance to JSON map
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: Map<String, dynamic>
  Map<String, dynamic> toJson() {
    return {
      'adult': adult,
      'backdrop_path': backdropPath,
      'genre_ids': genreIds,
      'id': id,
      'original_language': originalLanguage,
      'original_title': originalTitle,
      'overview': overview,
      'popularity': popularity,
      'poster_path': posterPath,
      'release_date': releaseDate,
      'title': title,
      'video': video,
      'vote_average': voteAverage,
      'vote_count': voteCount,
    };
  }

  /// Function Name: getPosterUrl
  ///
  /// Purpose: Get full URL for movie poster image
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: String URL or empty string if no poster
  String getPosterUrl() {
    if (posterPath == null || posterPath!.isEmpty) return '';
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  /// Function Name: getBackdropUrl
  ///
  /// Purpose: Get full URL for movie backdrop image
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: String URL or empty string if no backdrop
  String getBackdropUrl() {
    if (backdropPath == null || backdropPath!.isEmpty) return '';
    return 'https://image.tmdb.org/t/p/w500$backdropPath';
  }
}
