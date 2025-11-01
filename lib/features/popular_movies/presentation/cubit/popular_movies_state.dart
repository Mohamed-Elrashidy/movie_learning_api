/// ****************** FILE INFO ******************
/// File Name: popular_movies_state.dart
/// Purpose: State classes for PopularMoviesCubit
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import '../../data/models/movie_model.dart';

/// Function Name: PopularMoviesState (sealed class)
///
/// Purpose: Base state class for popular movies feature
///
/// Parameters:
/// - None
///
/// Returns: PopularMoviesState
sealed class PopularMoviesState {
  const PopularMoviesState();
}

/// Function Name: PopularMoviesInitial
///
/// Purpose: Initial state before any data is loaded
///
/// Parameters:
/// - None
///
/// Returns: PopularMoviesInitial
class PopularMoviesInitial extends PopularMoviesState {
  const PopularMoviesInitial();
}

/// Function Name: PopularMoviesLoading
///
/// Purpose: State when loading first page of movies
///
/// Parameters:
/// - None
///
/// Returns: PopularMoviesLoading
class PopularMoviesLoading extends PopularMoviesState {
  const PopularMoviesLoading();
}

/// Function Name: PopularMoviesLoadingMore
///
/// Purpose: State when loading additional pages while displaying current movies
///
/// Parameters:
/// - movies: Currently loaded movies
/// - currentPage: Current page number
///
/// Returns: PopularMoviesLoadingMore
class PopularMoviesLoadingMore extends PopularMoviesState {
  final List<MovieModel> movies;
  final int currentPage;

  const PopularMoviesLoadingMore({
    required this.movies,
    required this.currentPage,
  });
}

/// Function Name: PopularMoviesLoaded
///
/// Purpose: State when movies are successfully loaded
///
/// Parameters:
/// - movies: List of loaded movies
/// - currentPage: Current page number
/// - totalPages: Total number of pages available
/// - hasMore: Whether more pages are available to load
///
/// Returns: PopularMoviesLoaded
class PopularMoviesLoaded extends PopularMoviesState {
  final List<MovieModel> movies;
  final int currentPage;
  final int totalPages;
  final bool hasMore;

  const PopularMoviesLoaded({
    required this.movies,
    required this.currentPage,
    required this.totalPages,
  }) : hasMore = currentPage < totalPages;
}

/// Function Name: PopularMoviesError
///
/// Purpose: State when an error occurs during loading
///
/// Parameters:
/// - message: Error message
/// - movies: Previously loaded movies (if any)
///
/// Returns: PopularMoviesError
class PopularMoviesError extends PopularMoviesState {
  final String message;
  final List<MovieModel>? movies;

  const PopularMoviesError({required this.message, this.movies});
}
