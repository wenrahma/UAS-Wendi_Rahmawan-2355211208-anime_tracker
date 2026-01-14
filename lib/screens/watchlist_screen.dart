import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/watchlist_provider.dart';
import '../models/watchlist_item_model.dart';

class WatchlistScreen extends ConsumerWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final watchlistAsync = ref.watch(watchlistStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Watchlist'),
      ),
      body: watchlistAsync.when(
        data: (list) {
          if (list.isEmpty) {
            return const Center(
              child: Text('Watchlist kosong'),
            );
          }

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final WatchlistItemModel item = list[index];

              final bool isCompleted = item.status == 'completed';

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Image.network(
                    item.imageUrl,
                    width: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(item.title),
                  subtitle: Text(
                    'Status: ${item.status}'
                    '\nEpisode: ${item.progress} / ${item.totalEpisodes ?? "-"}'
                    '\nRating: ${item.rating}',
                  ),
                  isThreeLine: true,

                  trailing: isCompleted
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            ref
                                .read(watchlistActionProvider.notifier)
                                .delete(item.id);
                          },
                        ),

                  // 🔒 blokir klik kalau sudah completed
                  onTap: isCompleted
                      ? null
                      : () async {
                          final newProgress = item.progress + 1;

                          String newStatus;

                          if (item.totalEpisodes != null &&
                              newProgress >= item.totalEpisodes!) {
                            newStatus = 'completed';
                          } else {
                            newStatus = 'watching';
                          }

                          final updated = WatchlistItemModel(
                            id: item.id,
                            animeId: item.animeId,
                            title: item.title,
                            imageUrl: item.imageUrl,
                            status: newStatus,
                            progress: newProgress,
                            rating: item.rating,
                            totalEpisodes: item.totalEpisodes,
                          );

                          ref
                              .read(watchlistActionProvider.notifier)
                              .update(updated);
                        },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text(err.toString())),
      ),
    );
  }
}
