class WatchlistItemModel {
  final String id;
  final int animeId;
  final String title;
  final String imageUrl;
  final String status;
  final int progress;
  final double rating;
  final String note;
  final int? totalEpisodes;

  WatchlistItemModel({
    required this.id,
    required this.animeId,
    required this.title,
    required this.imageUrl,
    required this.status,
    required this.progress,
    required this.rating,
    required this.note,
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
      'note': note,
      'totalEpisodes': totalEpisodes,
    };
  }

  factory WatchlistItemModel.fromMap(
      String docId, Map<String, dynamic> map) {
    return WatchlistItemModel(
      id: docId,
      animeId: map['animeId'],
      title: map['title'],
      imageUrl: map['imageUrl'],
      status: map['status'],
      progress: map['progress'],
      rating: (map['rating'] ?? 0).toDouble(),
      note: map['note'] ?? '',
      totalEpisodes: map['totalEpisodes'],
    );
  }

  WatchlistItemModel copyWith({
    String? status,
    int? progress,
    double? rating,
    String? note,
  }) {
    return WatchlistItemModel(
      id: id,
      animeId: animeId,
      title: title,
      imageUrl: imageUrl,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      rating: rating ?? this.rating,
      note: note ?? this.note,
      totalEpisodes: totalEpisodes,
    );
  }
}
