import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/watchlist_provider.dart';
import '../widgets/watchlist_card.dart';
import '../models/watchlist_item_model.dart';

class WatchlistScreen extends ConsumerWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final watchlistAsync = ref.watch(watchlistStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Watchlist')),
      body: watchlistAsync.when(
        data: (list) => _buildList(list),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text(err.toString())),
      ),
    );
  }

  Widget _buildList(List<WatchlistItemModel> list) {
    if (list.isEmpty) {
      return const Center(child: Text('Watchlist kosong'));
    }

    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) => WatchlistCard(item: list[index]),
    );
  }
}