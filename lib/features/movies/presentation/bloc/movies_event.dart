import 'package:equatable/equatable.dart';
import '../../domain/entities/movie.dart';

abstract class MoviesEvent extends Equatable {
  const MoviesEvent();

  @override
  List<Object> get props => [];
}

class GetPopularMoviesEvent extends MoviesEvent {
  final bool isInitial;
  const GetPopularMoviesEvent({this.isInitial = false});

  @override
  List<Object> get props => [isInitial];
}

class GetMovieDetailsEvent extends MoviesEvent {
  final int movieId;
  const GetMovieDetailsEvent(this.movieId);

  @override
  List<Object> get props => [movieId];
}

class ToggleFavoriteEvent extends MoviesEvent {
  final Movie movie;
  const ToggleFavoriteEvent(this.movie);

  @override
  List<Object> get props => [movie];
}

class GetFavoriteMoviesEvent extends MoviesEvent {}
