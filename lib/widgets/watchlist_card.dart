import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/watchlist_item_model.dart';
import '../providers/watchlist_provider.dart';

class WatchlistCard extends ConsumerWidget {
  final WatchlistItemModel item;

  const WatchlistCard({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isCompleted = item.status == 'completed';

    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: Image.network(
          item.imageUrl,
          width: 50,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
        ),
        title: Text(item.title),
        subtitle: Text(
          'Status: ${item.status}\n'
          'Episode: ${item.progress} / ${item.totalEpisodes ?? "-"}\n'
          'Rating: ${item.rating}\n'
          'Note: ${item.note}',
        ),
        isThreeLine: true,
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => _deleteItem(ref),
        ),
        onTap: isCompleted ? null : () => _incrementProgress(ref),
        onLongPress: () => _showRatingDialog(context, ref),
      ),
    );
  }

  void _deleteItem(WidgetRef ref) {
    ref.read(watchlistActionProvider.notifier).delete(item.id);
  }

  void _incrementProgress(WidgetRef ref) {
    final newProgress = item.progress + 1;
    final newStatus = (item.totalEpisodes != null &&
            newProgress >= item.totalEpisodes!)
        ? 'completed'
        : 'watching';

    ref.read(watchlistActionProvider.notifier).update(
          item.copyWith(
            progress: newProgress,
            status: newStatus,
          ),
        );
  }
  void _showRatingDialog(BuildContext context, WidgetRef ref) {
    final ratingController = TextEditingController(
      text: item.rating.toString(),
    );
    final noteController = TextEditingController(text: item.note);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Rating & Catatan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: ratingController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Rating (0 - 10)',
              ),
            ),
            TextField(
              controller: noteController,
              decoration: const InputDecoration(
                labelText: 'Catatan',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(watchlistActionProvider.notifier).update(
                    item.copyWith(
                      rating:
                          double.tryParse(ratingController.text) ?? item.rating,
                      note: noteController.text,
                    ),
                  );
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}