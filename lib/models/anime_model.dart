class AnimeModel {
  final int id;
  final String title;
  final String imageUrl;
  final double? score;
  final int? episodes;
  final String? synopsis;

  AnimeModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.score,
    this.episodes,
    this.synopsis,
  });

  factory AnimeModel.fromJson(Map<String, dynamic> json) {
    final data = json['mal_id'];
    return AnimeModel(
      id: json['mal_id'],
      title: json['title'] ?? 'No title',
      imageUrl: json['images']?['jpg']?['image_url'] ??
          'https://via.placeholder.com/150',
      score: (json['score'] is int)
          ? (json['score'] as int).toDouble()
          : json['score'],
      episodes: json['episodes'],
      synopsis: json['synopsis'],
    );
  }
}
