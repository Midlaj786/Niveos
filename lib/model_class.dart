class MovieModel {
  final String title;
  final String overview;
  final String? release_date;
  final String posterPath;
  final String? backdrop_path;
  final String? original_language;
  final double? vote_average;
  final double? popularity;

MovieModel(
    {required this.title,
      required this.overview,
      required this.posterPath,
      this.backdrop_path,
      this.release_date,
      this.vote_average,
      this.popularity,
      this.original_language
  });
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      title: json['title'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdrop_path: json['backdrop_path'],
      release_date: json['release_date'],
      vote_average: (json['vote_average'] as num?)?.toDouble(),
      popularity: (json['popularity'] as num?)?.toDouble(),
      original_language: json['original_language'],
    );
  }
}
