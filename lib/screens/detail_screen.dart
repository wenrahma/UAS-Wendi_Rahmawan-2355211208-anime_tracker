import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/anime_provider.dart';
import '../providers/watchlist_provider.dart';
import '../models/watchlist_item_model.dart';

class DetailScreen extends ConsumerWidget {
  final int animeId;
  const DetailScreen({super.key, required this.animeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animeAsync = ref.watch(animeDetailProvider(animeId));
    final watchlistAsync = ref.watch(watchlistStreamProvider);

    if (animeAsync.isLoading || watchlistAsync.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (animeAsync.hasError) return Center(child: Text(animeAsync.error.toString()));
    if (watchlistAsync.hasError) return Center(child: Text(watchlistAsync.error.toString()));

    final anime = animeAsync.value!;
    final watchlist = watchlistAsync.value ?? [];
    final isAdded = watchlist.any((item) => item.animeId == anime.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // ← INI YANG PERLU
          children: [
            Center(
              child: Image.network(
                anime.imageUrl, 
                height: 200,
                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 100),
              ),
            ),
            const SizedBox(height: 12),
            Text(anime.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Episodes: ${anime.episodes ?? '-'}'),
            Text('Score: ${anime.score ?? '-'}'),
            const SizedBox(height: 16),
            Text(
              anime.synopsis ?? 'No synopsis available',
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: isAdded ? null : () => _addToWatchlist(context, ref, anime),
                child: Text(isAdded ? 'In Watchlist' : 'Add to Watchlist'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addToWatchlist(BuildContext context, WidgetRef ref, anime) async {
    final item = WatchlistItemModel(
      id: '',
      animeId: anime.id,
      title: anime.title,
      imageUrl: anime.imageUrl,
      status: 'plan',
      progress: 0,
      rating: 0,
      note: '',
      totalEpisodes: anime.episodes,
    );

    await ref.read(watchlistActionProvider.notifier).add(item);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Added to watchlist')),
      );
    }
  }
}