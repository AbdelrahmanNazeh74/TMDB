import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/movie.dart';

abstract class MovieRepository {
  Future<Either<Failure, List<Movie>>> getPopularMovies(int page);
  Future<Either<Failure, Movie>> getMovieDetails(int movieId);
  Future<Either<Failure, List<Movie>>> getFavoriteMovies();
  Future<Either<Failure, Unit>> addToFavorites(Movie movie);
  Future<Either<Failure, Unit>> removeFromFavorites(int movieId);
  bool isFavorite(int movieId);
}
