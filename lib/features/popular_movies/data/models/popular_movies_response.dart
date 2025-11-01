/// ****************** FILE INFO ******************
/// File Name: popular_movies_response.dart
/// Purpose: Data model for paginated popular movies API response
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import 'movie_model.dart';

/// Function Name: PopularMoviesResponse
///
/// Purpose: Represents the paginated response from popular movies API endpoint
///
/// Parameters:
/// - page: Current page number
/// - results: List of movies for current page
/// - totalPages: Total number of pages available
/// - totalResults: Total number of movies available
///
/// Returns: PopularMoviesResponse instance
class PopularMoviesResponse {
  final int page;
  final List<MovieModel> results;
  final int totalPages;
  final int totalResults;

  PopularMoviesResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  /// Function Name: fromJson
  ///
  /// Purpose: Create PopularMoviesResponse instance from JSON map
  ///
  /// Parameters:
  /// - json: Map<String, dynamic> from API response
  ///
  /// Returns: PopularMoviesResponse
  factory PopularMoviesResponse.fromJson(Map<String, dynamic> json) {
    return PopularMoviesResponse(
      page: json['page'] ?? 1,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((movieJson) => MovieModel.fromJson(movieJson))
              .toList() ??
          [],
      totalPages: json['total_pages'] ?? 0,
      totalResults: json['total_results'] ?? 0,
    );
  }

  /// Function Name: toJson
  ///
  /// Purpose: Convert PopularMoviesResponse instance to JSON map
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: Map<String, dynamic>
  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'results': results.map((movie) => movie.toJson()).toList(),
      'total_pages': totalPages,
      'total_results': totalResults,
    };
  }
}
