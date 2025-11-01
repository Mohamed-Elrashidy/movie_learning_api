/// ****************** FILE INFO ******************
/// File Name: popular_movies_page.dart
/// Purpose: Main page for displaying popular movies with pagination
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/dio_repository.dart';
import '../../../../core/theme/cubit/theme_cubit.dart';
import '../../data/repositories/popular_movies_repository.dart';
import '../cubit/popular_movies_cubit.dart';
import '../cubit/popular_movies_state.dart';
import '../widgets/movie_card.dart';

/// Function Name: PopularMoviesPage
///
/// Purpose: Display a paginated grid of popular movies
///
/// Parameters:
/// - None
///
/// Returns: Widget
class PopularMoviesPage extends StatelessWidget {
  const PopularMoviesPage({super.key});

  /// Function Name: build
  ///
  /// Purpose: Build the page with BlocProvider for PopularMoviesCubit
  ///
  /// Parameters:
  /// - context: BuildContext
  ///
  /// Returns: Widget
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DioRepository>(
      future: DioRepository.create(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return BlocProvider(
          create: (context) =>
              PopularMoviesCubit(PopularMoviesRepository(snapshot.data!))
                ..loadPopularMovies(),
          child: const _PopularMoviesView(),
        );
      },
    );
  }
}

/// Function Name: _PopularMoviesView
///
/// Purpose: Internal view widget for popular movies page
///
/// Parameters:
/// - None
///
/// Returns: Widget
class _PopularMoviesView extends StatefulWidget {
  const _PopularMoviesView();

  @override
  State<_PopularMoviesView> createState() => _PopularMoviesViewState();
}

class _PopularMoviesViewState extends State<_PopularMoviesView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Function Name: _onScroll
  ///
  /// Purpose: Handle scroll events to trigger pagination
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: void
  void _onScroll() {
    if (_isBottom) {
      context.read<PopularMoviesCubit>().loadMoreMovies();
    }
  }

  /// Function Name: _isBottom
  ///
  /// Purpose: Check if scrolled to bottom of the list
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: bool
  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  /// Function Name: build
  ///
  /// Purpose: Build the movies view with BlocBuilder
  ///
  /// Parameters:
  /// - context: BuildContext
  ///
  /// Returns: Widget
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popular Movies'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              context.read<ThemeCubit>().toggleThemeMode();
            },
            tooltip: 'Toggle Theme',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<PopularMoviesCubit>().refreshMovies();
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: BlocBuilder<PopularMoviesCubit, PopularMoviesState>(
        builder: (context, state) {
          return switch (state) {
            PopularMoviesInitial() => const Center(
              child: Text('Press refresh to load movies'),
            ),
            PopularMoviesLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            PopularMoviesLoaded() => _buildMoviesGrid(
              state.movies,
              state.hasMore,
            ),
            PopularMoviesLoadingMore() => _buildMoviesGrid(
              state.movies,
              true,
              isLoadingMore: true,
            ),
            PopularMoviesError() => _buildError(state.message, state.movies),
          };
        },
      ),
    );
  }

  /// Function Name: _buildMoviesGrid
  ///
  /// Purpose: Build the grid of movie cards
  ///
  /// Parameters:
  /// - movies: List of movies to display
  /// - hasMore: Whether more movies can be loaded
  /// - isLoadingMore: Whether currently loading more movies
  ///
  /// Returns: Widget
  Widget _buildMoviesGrid(
    List movies,
    bool hasMore, {
    bool isLoadingMore = false,
  }) {
    if (movies.isEmpty) {
      return const Center(child: Text('No movies found'));
    }

    return RefreshIndicator(
      onRefresh: () => context.read<PopularMoviesCubit>().refreshMovies(),
      child: GridView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: movies.length + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= movies.length) {
            return const Center(child: CircularProgressIndicator());
          }

          return MovieCard(
            movie: movies[index],
            onTap: () {
              _showMovieDetails(context, movies[index]);
            },
          );
        },
      ),
    );
  }

  /// Function Name: _buildError
  ///
  /// Purpose: Build error view with retry option
  ///
  /// Parameters:
  /// - message: Error message to display
  /// - previousMovies: Previously loaded movies (if any)
  ///
  /// Returns: Widget
  Widget _buildError(String message, List? previousMovies) {
    if (previousMovies != null && previousMovies.isNotEmpty) {
      return Column(
        children: [
          Expanded(child: _buildMoviesGrid(previousMovies, false)),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.red[100],
            child: Row(
              children: [
                const Icon(Icons.error, color: Colors.red),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Failed to load more movies',
                    style: TextStyle(color: Colors.red[900]),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context.read<PopularMoviesCubit>().loadMoreMovies();
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Error loading movies',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              context.read<PopularMoviesCubit>().loadPopularMovies();
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  /// Function Name: _showMovieDetails
  ///
  /// Purpose: Show movie details in a bottom sheet
  ///
  /// Parameters:
  /// - context: BuildContext
  /// - movie: Movie to display details for
  ///
  /// Returns: void
  void _showMovieDetails(BuildContext context, movie) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Backdrop Image
                  if (movie.getBackdropUrl().isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        movie.getBackdropUrl(),
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                  const SizedBox(height: 16),

                  // Title
                  Text(
                    movie.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Rating and Date
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        '${movie.voteAverage.toStringAsFixed(1)} (${movie.voteCount} votes)',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.calendar_today, size: 16),
                      const SizedBox(width: 4),
                      Text(movie.releaseDate),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Overview
                  Text(
                    'Overview',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    movie.overview,
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 16),

                  // Additional Info
                  _buildInfoRow('Original Title', movie.originalTitle),
                  _buildInfoRow(
                    'Language',
                    movie.originalLanguage.toUpperCase(),
                  ),
                  _buildInfoRow(
                    'Popularity',
                    movie.popularity.toStringAsFixed(0),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Function Name: _buildInfoRow
  ///
  /// Purpose: Build a row displaying movie information
  ///
  /// Parameters:
  /// - label: Label for the information
  /// - value: Value to display
  ///
  /// Returns: Widget
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
