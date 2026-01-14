import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/watchlist_item_model.dart';
import '../services/firestore_service.dart';

const dummyUserId = "testUser";

/// service provider
final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});

/// stream watchlist user
final watchlistStreamProvider =
    StreamProvider<List<WatchlistItemModel>>((ref) {
  final service = ref.watch(firestoreServiceProvider);
  return service.getWatchlist(dummyUserId);
});

/// notifier untuk aksi CRUD
class WatchlistNotifier extends StateNotifier<AsyncValue<void>> {
  final FirestoreService service;

  WatchlistNotifier(this.service) : super(const AsyncData(null));

  Future<void> add(WatchlistItemModel item) async {
    state = const AsyncLoading();
    try {
      await service.addToWatchlist(dummyUserId, item);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> update(WatchlistItemModel item) async {
    state = const AsyncLoading();
    try {
      await service.updateWatchlistItem(dummyUserId, item);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> delete(String id) async {
    state = const AsyncLoading();
    try {
      await service.deleteFromWatchlist(dummyUserId, id);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}

/// provider untuk notifier
final watchlistActionProvider =
    StateNotifierProvider<WatchlistNotifier, AsyncValue<void>>((ref) {
  final service = ref.watch(firestoreServiceProvider);
  return WatchlistNotifier(service);
});
