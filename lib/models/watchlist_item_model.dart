class WatchlistItemModel {
  final String id;
  final int animeId;
  final String title;
  final String imageUrl;
  final String status; // plan, watching, completed
  final int progress; // episode yang sudah ditonton
  final double rating;
  final int? totalEpisodes; // episode total anime

  WatchlistItemModel({
    required this.id,
    required this.animeId,
    required this.title,
    required this.imageUrl,
    required this.status,
    required this.progress,
    required this.rating,
    this.totalEpisodes,
  });

  Map<String, dynamic> toMap() {
    return {
      'animeId': animeId,
      'title': title,
      'imageUrl': imageUrl,
      'status': status,
      'progress': progress,
      'rating': rating,
      'totalEpisodes': totalEpisodes,
    };
  }

  factory WatchlistItemModel.fromMap(String docId, Map<String, dynamic> map) {
    return WatchlistItemModel(
      id: docId,
      animeId: map['animeId'],
      title: map['title'],
      imageUrl: map['imageUrl'],
      status: map['status'],
      progress: map['progress'],
      rating: (map['rating'] as num).toDouble(),
      totalEpisodes: map['totalEpisodes'],
    );
  }
}
