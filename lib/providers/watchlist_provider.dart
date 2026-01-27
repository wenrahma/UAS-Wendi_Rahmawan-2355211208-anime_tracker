import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/watchlist_item_model.dart';
import '../services/firestore_service.dart';
import 'auth_provider.dart';

final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});

final watchlistStreamProvider =
    StreamProvider<List<WatchlistItemModel>>((ref) {
  final userId = ref.watch(userIdProvider);

  if (userId == null) {
    return const Stream.empty();
  }

  final service = ref.watch(firestoreServiceProvider);
  return service.getWatchlist(userId);
});

final watchlistActionProvider =
    NotifierProvider<WatchlistNotifier, AsyncValue<void>>(
  WatchlistNotifier.new,
);

class WatchlistNotifier extends Notifier<AsyncValue<void>> {
  late final FirestoreService _service;

  @override
  AsyncValue<void> build() {
    _service = ref.read(firestoreServiceProvider);
    return const AsyncData(null);
  }

  Future<bool> add(WatchlistItemModel item) async {
    final userId = ref.read(userIdProvider);
    if (userId == null) return false;

    state = const AsyncLoading();
    try {
      final exists =
          await _service.isAnimeInWatchlist(userId, item.animeId);

      if (exists) {
        state = const AsyncData(null);
        return false;
      }

      await _service.addToWatchlist(userId, item);
      state = const AsyncData(null);
      return true;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }

  Future<void> update(WatchlistItemModel item) async {
    final userId = ref.read(userIdProvider);
    if (userId == null) return;

    state = const AsyncLoading();
    try {
      await _service.updateWatchlistItem(userId, item);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> delete(String id) async {
    final userId = ref.read(userIdProvider);
    if (userId == null) return;

    state = const AsyncLoading();
    try {
      await _service.deleteFromWatchlist(userId, id);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
