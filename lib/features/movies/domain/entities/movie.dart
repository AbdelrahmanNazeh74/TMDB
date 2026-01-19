import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final int id;
  final String title;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final String releaseDate;
  final double voteAverage;

  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.releaseDate,
    required this.voteAverage,
  });

  String get releaseYear => releaseDate.isNotEmpty ? releaseDate.split('-')[0] : 'N/A';

  @override
  List<Object?> get props => [id, title, overview, posterPath, backdropPath, releaseDate, voteAverage];
}
