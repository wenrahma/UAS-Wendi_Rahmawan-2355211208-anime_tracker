import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/watchlist_item_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _watchlist(String userId) {
    return _db.collection('users').doc(userId).collection('watchlist');
  }

  Future<bool> isAnimeInWatchlist(String userId, int animeId) async {
    final query = await _watchlist(userId)
        .where('animeId', isEqualTo: animeId)
        .limit(1)
        .get();

    return query.docs.isNotEmpty;
  }

  Future<bool> addToWatchlist(String userId, WatchlistItemModel item) async {
    final exists = await isAnimeInWatchlist(userId, item.animeId);

    if (exists) {
      return false;
    }

    await _watchlist(userId).add(item.toMap());
    return true;
  }

  Stream<List<WatchlistItemModel>> getWatchlist(String userId) {
    return _watchlist(userId).snapshots().map((snapshot) {
      return snapshot.docs
          .map(
            (doc) => WatchlistItemModel.fromMap(
              doc.id,
              doc.data(),
            ),
          )
          .toList();
    });
  }

  Future<void> updateWatchlistItem(
    String userId,
    WatchlistItemModel item,
  ) async {
    await _watchlist(userId).doc(item.id).update(item.toMap());
  }

  Future<void> deleteFromWatchlist(
    String userId,
    String itemId,
  ) async {
    await _watchlist(userId).doc(itemId).delete();
  }
}
