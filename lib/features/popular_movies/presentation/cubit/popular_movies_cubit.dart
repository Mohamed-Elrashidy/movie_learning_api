/// ****************** FILE INFO ******************
/// File Name: popular_movies_cubit.dart
/// Purpose: Cubit for managing popular movies state and pagination
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/movie_model.dart';
import '../../data/repositories/popular_movies_repository.dart';
import 'popular_movies_state.dart';

/// Function Name: PopularMoviesCubit
///
/// Purpose: Manages state and business logic for popular movies feature with pagination
///
/// Parameters:
/// - repository: PopularMoviesRepository for data fetching
///
/// Returns: PopularMoviesCubit instance
class PopularMoviesCubit extends Cubit<PopularMoviesState> {
  final PopularMoviesRepository _repository;

  List<MovieModel> _allMovies = [];
  int _currentPage = 0;
  int _totalPages = 0;
  bool _isFetchingMore = false;

  PopularMoviesCubit(this._repository) : super(const PopularMoviesInitial());

  /// Function Name: loadPopularMovies
  ///
  /// Purpose: Load the first page of popular movies
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: Future<void>
  Future<void> loadPopularMovies() async {
    try {
      emit(const PopularMoviesLoading());

      final response = await _repository.getPopularMoviesWithCache(page: 1);

      _allMovies = response.results;
      _currentPage = response.page;
      _totalPages = response.totalPages;

      emit(
        PopularMoviesLoaded(
          movies: _allMovies,
          currentPage: _currentPage,
          totalPages: _totalPages,
        ),
      );
    } catch (e) {
      emit(PopularMoviesError(message: e.toString()));
    }
  }

  /// Function Name: loadMoreMovies
  ///
  /// Purpose: Load the next page of popular movies
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: Future<void>
  Future<void> loadMoreMovies() async {
    if (_isFetchingMore || _currentPage >= _totalPages) return;

    try {
      _isFetchingMore = true;

      emit(
        PopularMoviesLoadingMore(movies: _allMovies, currentPage: _currentPage),
      );

      final nextPage = _currentPage + 1;
      final response = await _repository.getPopularMoviesWithCache(
        page: nextPage,
      );

      _allMovies.addAll(response.results);
      _currentPage = response.page;
      _totalPages = response.totalPages;

      emit(
        PopularMoviesLoaded(
          movies: _allMovies,
          currentPage: _currentPage,
          totalPages: _totalPages,
        ),
      );
    } catch (e) {
      emit(PopularMoviesError(message: e.toString(), movies: _allMovies));
    } finally {
      _isFetchingMore = false;
    }
  }

  /// Function Name: refreshMovies
  ///
  /// Purpose: Refresh the movies list by reloading from first page
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: Future<void>
  Future<void> refreshMovies() async {
    _allMovies.clear();
    _currentPage = 0;
    _totalPages = 0;
    await loadPopularMovies();
  }
}
