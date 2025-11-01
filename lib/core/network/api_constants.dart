/// ****************** FILE INFO ******************
/// File Name: api_constants.dart
/// Purpose: API constants for TMDB API endpoints
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

/// Function Name: ApiConstants
///
/// Purpose: Provides API base URL and endpoint constants
///
/// Parameters:
/// - None
///
/// Returns: ApiConstants static methods
class ApiConstants {
  static String get baseUrl => "https://api.themoviedb.org/";
  static String get popularMoviesEndpoint => "3/movie/popular";

  // Add your TMDB API key here
  // Get your API key from: https://www.themoviedb.org/settings/api
  static const String apiKey =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI4MDM3ODA3ZDZiNjhiNDVhNzU5MjM5YmNkOTA3OTQ3NCIsIm5iZiI6MTY3ODgxMTc4My4yNzcsInN1YiI6IjY0MTBhMjg3ZTE4ZTNmMDg0MDNiOWVkNCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.Z4AzvUtsjTK48GVAvzPJostHBBuxEULTvJHlL_ze_rM';
}
