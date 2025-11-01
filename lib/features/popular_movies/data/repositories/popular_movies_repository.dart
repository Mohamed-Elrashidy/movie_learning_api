/// ****************** FILE INFO ******************
/// File Name: popular_movies_repository.dart
/// Purpose: Repository for fetching popular movies from TMDB API
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import 'package:dio/dio.dart';

import '../../../../core/database/database_helper.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/network/dio_repository.dart';
import '../models/movie_model.dart';
import '../models/popular_movies_response.dart';

/// Function Name: PopularMoviesRepository
///
/// Purpose: Handles data fetching for popular movies with pagination
///
/// Parameters:
/// - dioRepository: DioRepository instance for HTTP requests
///
/// Returns: PopularMoviesRepository instance
class PopularMoviesRepository {
  final DioRepository _dioRepository;

  PopularMoviesRepository(this._dioRepository);

  /// Function Name: getPopularMovies
  ///
  /// Purpose: Fetch popular movies for a specific page
  ///
  /// Parameters:
  /// - page: Page number to fetch (default: 1)
  /// - language: Language code (default: 'en-US')
  ///
  /// Returns: Future<PopularMoviesResponse>
  Future<PopularMoviesResponse> getPopularMovies({
    int page = 1,
    String language = 'en-US',
  }) async {
    try {
      final url =
          '${ApiConstants.baseUrl}${ApiConstants.popularMoviesEndpoint}';

      final response = await _dioRepository.get(
        url,
        queryParameters: {'language': language, 'page': page},
        options: Options(
          headers: {
            'Authorization': 'Bearer ${ApiConstants.apiKey}',
            'accept': 'application/json',
          },
        ),
      );

      return PopularMoviesResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to load popular movies: $e');
    }
  }

  /// Function Name: getPopularMoviesWithCache
  ///
  /// Purpose: Fetch popular movies with caching support
  ///
  /// Parameters:
  /// - page: Page number to fetch (default: 1)
  /// - language: Language code (default: 'en-US')
  ///
  /// Returns: Future<PopularMoviesResponse>
  Future<PopularMoviesResponse> getPopularMoviesWithCache({
    int page = 1,
    String language = 'en-US',
  }) async {
    final dbHelper = DatabaseHelper();

    try {
      // Fetch from API
      final url =
          '${ApiConstants.baseUrl}${ApiConstants.popularMoviesEndpoint}';

      final response = await _dioRepository.get(
        url,
        queryParameters: {'language': language, 'page': page},
        options: Options(
          headers: {
            'Authorization': 'Bearer ${ApiConstants.apiKey}',
            'accept': 'application/json',
          },
        ),
      );

      final movies = List<Map<String, dynamic>>.from(response.data['results']);

      // Cache data in SQLite (only for page 1 to keep it simple)
      if (page == 1) {
        await dbHelper.clearMovies();
        for (var movie in movies) {
          await dbHelper.insertMovie({
            'id': movie['id'],
            'title': movie['title'],
            'overview': movie['overview'],
            'posterPath': movie['poster_path'],
          });
        }
      }

      return PopularMoviesResponse.fromJson(response.data);
    } catch (e) {
      // Fetch from SQLite if API fails (only for page 1)
      if (page == 1) {
        final cachedMovies = await dbHelper.getMovies();

        // Convert cached data to PopularMoviesResponse format
        return PopularMoviesResponse(
          page: 1,
          results: cachedMovies
              .map(
                (movie) => {
                  'id': movie['id'],
                  'title': movie['title'],
                  'overview': movie['overview'],
                  'poster_path': movie['posterPath'],
                  'vote_average': 0.0,
                  'release_date': '',
                },
              )
              .map((json) => MovieModel.fromJson(json))
              .toList(),
          totalPages: 1,
          totalResults: cachedMovies.length,
        );
      }

      // For other pages, rethrow the error
      throw Exception('Failed to load popular movies: $e');
    }
  }
}
