import 'package:equatable/equatable.dart';
import '../../domain/entities/movie.dart';

enum MoviesStatus { initial, loading, success, failure }

class MoviesState extends Equatable {
  final MoviesStatus status;
  final List<Movie> movies;
  final List<Movie> favorites;
  final Movie? selectedMovie;
  final bool hasReachedMax;
  final int currentPage;
  final String errorMessage;

  const MoviesState({
    this.status = MoviesStatus.initial,
    this.movies = const [],
    this.favorites = const [],
    this.selectedMovie,
    this.hasReachedMax = false,
    this.currentPage = 1,
    this.errorMessage = '',
  });

  MoviesState copyWith({
    MoviesStatus? status,
    List<Movie>? movies,
    List<Movie>? favorites,
    Movie? selectedMovie,
    bool? hasReachedMax,
    int? currentPage,
    String? errorMessage,
  }) {
    return MoviesState(
      status: status ?? this.status,
      movies: movies ?? this.movies,
      favorites: favorites ?? this.favorites,
      selectedMovie: selectedMovie ?? this.selectedMovie,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        movies,
        favorites,
        selectedMovie,
        hasReachedMax,
        currentPage,
        errorMessage,
      ];
}
