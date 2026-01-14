import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../providers/anime_provider.dart';
import '../providers/watchlist_provider.dart';
import '../models/watchlist_item_model.dart';

class DetailScreen extends ConsumerWidget {
  final int animeId;

  const DetailScreen({super.key, required this.animeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(animeDetailProvider(animeId));
    final watchlistAsync = ref.watch(watchlistStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Anime Detail'),
      ),
      body: detailAsync.when(
        data: (anime) {
          return watchlistAsync.when(
            data: (watchlist) {
              // cek apakah anime sudah ada di watchlist
              final alreadyAdded = watchlist.any(
                (item) => item.animeId == anime.id,
              );

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Image.network(
                        anime.imageUrl,
                        height: 200,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      anime.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text("Episodes: ${anime.episodes ?? '-'}"),
                    const SizedBox(height: 8),
                    Text("Score: ${anime.score ?? '-'}"),
                    const SizedBox(height: 16),
                    Text(
                      anime.synopsis ?? 'No synopsis available',
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 20),

                    Center(
                      child: ElevatedButton.icon(
                        icon: Icon(
                          alreadyAdded ? Icons.check : Icons.add,
                        ),
                        label: Text(
                          alreadyAdded
                              ? 'Sudah di Watchlist'
                              : 'Add to Watchlist',
                        ),

                        // 🔒 kalau sudah ada → tombol disable
                        onPressed: alreadyAdded
                            ? null
                            : () async {
                                final watchlistItem = WatchlistItemModel(
                                  id: '',
                                  animeId: anime.id,
                                  title: anime.title,
                                  imageUrl: anime.imageUrl,
                                  status: 'plan',
                                  progress: 0,
                                  rating: 0,
                                  totalEpisodes: anime.episodes,
                                );

                                await ref
                                    .read(watchlistActionProvider.notifier)
                                    .add(watchlistItem);

                                Fluttertoast.showToast(
                                  msg:
                                      "Berhasil ditambahkan ke watchlist 👍",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                );
                              },
                      ),
                    ),
                  ],
                ),
              );
            },
            loading: () =>
                const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text(err.toString())),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text(err.toString())),
      ),
    );
  }
}
