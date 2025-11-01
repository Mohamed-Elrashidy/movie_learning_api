# Popular Movies Feature - Documentation

## Getting Your TMDB API Key

1. Go to [The Movie Database (TMDB)](https://www.themoviedb.org/)
2. Create a free account or sign in
3. Go to Settings → API
4. Request an API key (select "Developer" option)
5. Copy your API key

## Adding Your API Key

Open the file: `lib/core/network/api_constants.dart`

Replace `'YOUR_API_KEY_HERE'` with your actual API key:

```dart
static const String apiKey = 'your_actual_api_key_here';
```

## Features

- ✅ Display popular movies in a grid layout
- ✅ Infinite scroll pagination
- ✅ Pull-to-refresh
- ✅ Movie details bottom sheet
- ✅ HTTP response caching with Dio
- ✅ Error handling with retry
- ✅ Loading states
- ✅ Dark/Light theme support with persistence
- ✅ Theme toggle button in app bar

## API Endpoint

The app uses the TMDB Popular Movies endpoint:
```
https://api.themoviedb.org/3/movie/popular?language=en-US&page={page}
```

## Architecture

The feature follows Clean Architecture principles with BLoC pattern:

```
features/popular_movies/
├── data/
│   ├── models/                      # Data models
│   │   ├── movie_model.dart         # Individual movie model
│   │   └── popular_movies_response.dart  # API response model
│   └── repositories/                # Data repositories
│       └── popular_movies_repository.dart  # Data fetching logic
└── presentation/
    ├── cubit/                       # State management
    │   ├── popular_movies_cubit.dart    # Business logic
    │   └── popular_movies_state.dart    # State classes
    ├── pages/                       # UI screens
    │   └── popular_movies_page.dart     # Main page
    └── widgets/                     # Reusable components
        └── movie_card.dart              # Movie card widget
```

## State Management

The feature uses Cubit (part of flutter_bloc) with the following states:

- **PopularMoviesInitial**: Initial state before loading
- **PopularMoviesLoading**: Loading first page
- **PopularMoviesLoadingMore**: Loading additional pages
- **PopularMoviesLoaded**: Successfully loaded movies
- **PopularMoviesError**: Error occurred during loading

## Data Models

### MovieModel
Represents a single movie with fields:
- `adult`: Boolean for adult content
- `backdropPath`: Backdrop image path
- `genreIds`: List of genre IDs
- `id`: Movie ID
- `originalLanguage`: Original language
- `originalTitle`: Original title
- `overview`: Movie description
- `popularity`: Popularity score
- `posterPath`: Poster image path
- `releaseDate`: Release date
- `title`: Movie title
- `video`: Has video flag
- `voteAverage`: Average rating
- `voteCount`: Number of votes

### PopularMoviesResponse
Represents paginated API response:
- `page`: Current page number
- `results`: List of MovieModel
- `totalPages`: Total pages available
- `totalResults`: Total movies available

## How Pagination Works

1. **Initial Load**: Loads page 1 when app starts
2. **Scroll Detection**: Monitors scroll position
3. **Load More**: Triggers when scrolled to 90% of content
4. **Append Data**: New movies are appended to existing list
5. **No Duplicates**: Each page is loaded only once

## Caching Strategy

The app uses `dio_cache_interceptor` with Hive storage:

- **Fresh Duration**: 1 minute
- **Stale Duration**: 7 days
- **Policy**: Cache first (prefers cached data)
- **Error Handling**: Uses cache on network errors (except 401, 403)

## Theme Persistence

Theme mode is saved to local storage using SharedPreferences:

1. **Load on Start**: Reads saved theme from storage
2. **Toggle**: Cycles through Light → Dark → System
3. **Persist**: Saves each change to storage
4. **Apply**: Updates MaterialApp theme mode

## UI Components

### PopularMoviesPage
- Grid layout with 2 columns
- Pull-to-refresh support
- Infinite scroll pagination
- Loading indicators
- Error handling with retry

### MovieCard
- Movie poster image
- Movie title
- Rating with star icon
- Release year
- Tap to view details

### Movie Details Bottom Sheet
- Backdrop image
- Full title
- Rating and vote count
- Release date
- Overview text
- Additional information

## Error Handling

The app handles errors gracefully:

1. **Network Errors**: Shows error message with retry button
2. **Load More Errors**: Shows error bar at bottom with retry
3. **Image Loading Errors**: Shows placeholder icon
4. **Empty States**: Shows "No movies found" message

## Running the App

1. Ensure API key is configured
2. Install dependencies: `flutter pub get`
3. Run the app: `flutter run`

## Testing the Features

### Pagination
- Scroll down to load more movies
- Observe loading indicator at bottom
- Verify new movies appear

### Theme Toggle
- Tap theme icon in app bar
- Observe theme change
- Restart app to verify persistence

### Pull-to-Refresh
- Pull down on the movie list
- Observe refresh indicator
- Verify list reloads from page 1

### Movie Details
- Tap any movie card
- View details in bottom sheet
- Swipe down to dismiss

## Troubleshooting

### No Movies Loading
- Verify API key is correct
- Check internet connection
- Look for errors in console

### Images Not Loading
- Verify TMDB CDN is accessible
- Check image URLs in console
- Verify posterPath is not null

### Theme Not Persisting
- Check SharedPreferences permissions
- Verify theme loading in main.dart
- Check for errors during save/load

## Author
Mohamed Elrashidy
Created: 31/10/2025

    ├── cubit/              # State management
    │   ├── popular_movies_cubit.dart
    │   └── popular_movies_state.dart
    ├── pages/              # UI pages
    │   └── popular_movies_page.dart
    └── widgets/            # Reusable widgets
        └── movie_card.dart
```

## State Management

Using **Cubit** (from flutter_bloc) for state management:

- `PopularMoviesInitial` - Initial state
- `PopularMoviesLoading` - Loading first page
- `PopularMoviesLoadingMore` - Loading additional pages
- `PopularMoviesLoaded` - Data loaded successfully
- `PopularMoviesError` - Error occurred

## Dependencies

All required dependencies are already in `pubspec.yaml`:
- `flutter_bloc: ^9.1.1` - State management
- `dio: ^5.4.3+1` - HTTP client
- `dio_cache_interceptor` - Response caching
- `dio_cache_interceptor_hive_store: ^4.0.0` - Persistent cache store
- `path_provider: ^2.1.4` - File system paths

## Running the App

```bash
# Get dependencies
flutter pub get

# Run the app
flutter run
```

## Testing the Feature

1. The app will automatically load popular movies on launch
2. Scroll down to load more movies (pagination)
3. Pull down to refresh the list
4. Tap on any movie card to see details
5. Switch between light/dark themes using the theme toggle

## Troubleshooting

### Movies Not Loading
- Check your API key is correct
- Ensure you have internet connection
- Check the console for error messages

### Images Not Displaying
- TMDB image URLs require HTTPS
- Check if the poster_path/backdrop_path is present in the response
- Verify network connectivity

