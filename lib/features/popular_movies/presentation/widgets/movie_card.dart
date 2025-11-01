/// ****************** FILE INFO ******************
/// File Name: movie_card.dart
/// Purpose: Widget for displaying individual movie card in the grid
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import 'package:flutter/material.dart';

import '../../data/models/movie_model.dart';

/// Function Name: MovieCard
///
/// Purpose: Display a movie card with poster, title, and rating
///
/// Parameters:
/// - movie: MovieModel to display
/// - onTap: Callback when card is tapped
///
/// Returns: Widget
class MovieCard extends StatelessWidget {
  final MovieModel movie;
  final VoidCallback? onTap;

  const MovieCard({super.key, required this.movie, this.onTap});

  /// Function Name: build
  ///
  /// Purpose: Build the movie card widget
  ///
  /// Parameters:
  /// - context: BuildContext
  ///
  /// Returns: Widget
  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Poster
            Expanded(child: _buildPoster()),

            // Movie Info
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    movie.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // Rating and Release Date
                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        movie.voteAverage.toStringAsFixed(1),
                        style: const TextStyle(fontSize: 12),
                      ),
                      const Spacer(),
                      Text(
                        _formatReleaseDate(movie.releaseDate),
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Function Name: _buildPoster
  ///
  /// Purpose: Build the poster image with loading and error states
  ///
  /// Parameters:
  /// - None
  ///
  /// Returns: Widget
  Widget _buildPoster() {
    final posterUrl = movie.getPosterUrl();

    if (posterUrl.isEmpty) {
      return Container(
        color: Colors.grey[300],
        child: const Center(
          child: Icon(Icons.movie, size: 48, color: Colors.grey),
        ),
      );
    }

    return Image.network(
      posterUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(
          child: CircularProgressIndicator(
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                : null,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[300],
          child: const Center(
            child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
          ),
        );
      },
    );
  }

  /// Function Name: _formatReleaseDate
  ///
  /// Purpose: Format release date to display only year
  ///
  /// Parameters:
  /// - date: Release date string
  ///
  /// Returns: String formatted year
  String _formatReleaseDate(String date) {
    if (date.isEmpty) return '';
    try {
      final parts = date.split('-');
      return parts.isNotEmpty ? parts[0] : '';
    } catch (e) {
      return '';
    }
  }
}
