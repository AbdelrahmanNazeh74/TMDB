import 'package:hive_flutter/hive_flutter.dart';
import '../models/movie_model.dart';
import '../../../../core/error/exceptions.dart';

abstract class MovieLocalDataSource {
  Future<void> cacheFavoriteMovie(MovieModel movie);
  Future<void> removeFavoriteMovie(int movieId);
  Future<List<MovieModel>> getFavoriteMovies();
  bool isFavorite(int movieId);
}

class MovieLocalDataSourceImpl implements MovieLocalDataSource {
  final Box hive;

  MovieLocalDataSourceImpl({required this.hive});

  @override
  Future<void> cacheFavoriteMovie(MovieModel movie) async {
    try {
      await hive.put(movie.id, movie.toJson());
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> removeFavoriteMovie(int movieId) async {
    try {
      await hive.delete(movieId);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<List<MovieModel>> getFavoriteMovies() async {
    try {
      final List<MovieModel> favorites = [];
      for (var key in hive.keys) {
        final json = hive.get(key);
        if (json != null) {
          favorites.add(MovieModel.fromJson(Map<String, dynamic>.from(json)));
        }
      }
      return favorites;
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  bool isFavorite(int movieId) {
    return hive.containsKey(movieId);
  }
}
