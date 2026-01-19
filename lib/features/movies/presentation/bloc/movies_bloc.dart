import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_popular_movies.dart';
import '../../domain/usecases/get_movie_details.dart';
import '../../domain/usecases/get_favorite_movies.dart';
import '../../domain/usecases/toggle_favorite.dart';
import '../../domain/repositories/movie_repository.dart';
import 'movies_event.dart';
import 'movies_state.dart';

class MoviesBloc extends Bloc<MoviesEvent, MoviesState> {
  final GetPopularMovies getPopularMovies;
  final GetMovieDetails getMovieDetails;
  final GetFavoriteMovies getFavoriteMovies;
  final ToggleFavorite toggleFavorite;
  final MovieRepository repository;

  MoviesBloc({
    required this.getPopularMovies,
    required this.getMovieDetails,
    required this.getFavoriteMovies,
    required this.toggleFavorite,
    required this.repository,
  }) : super(const MoviesState()) {
    on<GetPopularMoviesEvent>(_onGetPopularMovies);
    on<GetMovieDetailsEvent>(_onGetMovieDetails);
    on<GetFavoriteMoviesEvent>(_onGetFavoriteMovies);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  Future<void> _onGetPopularMovies(
    GetPopularMoviesEvent event,
    Emitter<MoviesState> emit,
  ) async {
    if (state.hasReachedMax && !event.isInitial) return;

    if (event.isInitial) {
      emit(state.copyWith(status: MoviesStatus.loading, currentPage: 1, hasReachedMax: false, movies: []));
    }

    final result = await getPopularMovies(state.currentPage);

    result.fold(
      (failure) => emit(state.copyWith(status: MoviesStatus.failure, errorMessage: failure.message)),
      (movies) {
        emit(movies.isEmpty
            ? state.copyWith(hasReachedMax: true)
            : state.copyWith(
                status: MoviesStatus.success,
                movies: List.of(state.movies)..addAll(movies),
                currentPage: state.currentPage + 1,
                hasReachedMax: false,
              ));
      },
    );
  }

  Future<void> _onGetMovieDetails(
    GetMovieDetailsEvent event,
    Emitter<MoviesState> emit,
  ) async {
    emit(state.copyWith(status: MoviesStatus.loading));
    final result = await getMovieDetails(event.movieId);

    result.fold(
      (failure) => emit(state.copyWith(status: MoviesStatus.failure, errorMessage: failure.message)),
      (movie) => emit(state.copyWith(status: MoviesStatus.success, selectedMovie: movie)),
    );
  }

  Future<void> _onGetFavoriteMovies(
    GetFavoriteMoviesEvent event,
    Emitter<MoviesState> emit,
  ) async {
    final result = await getFavoriteMovies();
    result.fold(
      (failure) => emit(state.copyWith(status: MoviesStatus.failure, errorMessage: failure.message)),
      (favorites) => emit(state.copyWith(favorites: favorites)),
    );
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<MoviesState> emit,
  ) async {
    final result = await toggleFavorite(event.movie);
    result.fold(
      (failure) => null, // Handle error if needed
      (_) {
        add(GetFavoriteMoviesEvent());
      },
    );
  }

  bool isFavorite(int movieId) => repository.isFavorite(movieId);
}
