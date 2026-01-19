import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/movie.dart';
import '../repositories/movie_repository.dart';

class ToggleFavorite {
  final MovieRepository repository;

  ToggleFavorite(this.repository);

  Future<Either<Failure, Unit>> call(Movie movie) async {
    final isFavorite = repository.isFavorite(movie.id);
    if (isFavorite) {
      return await repository.removeFromFavorites(movie.id);
    } else {
      return await repository.addToFavorites(movie);
    }
  }
}
