import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/anime_provider.dart';
import '../models/anime_model.dart';
import 'detail_screen.dart';
import 'watchlist_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topAnimeAsync = ref.watch(topAnimeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Anime'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const WatchlistScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: topAnimeAsync.when(
        data: (animeList) {
          return ListView.builder(
            itemCount: animeList.length,
            itemBuilder: (context, index) {
              final AnimeModel anime = animeList[index];
              return ListTile(
                leading: Image.network(
                  anime.imageUrl,
                  width: 50,
                  fit: BoxFit.cover,
                ),
                title: Text(anime.title),
                subtitle: Text('Score: ${anime.score ?? '-'}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(animeId: anime.id),
                    ),
                  );
                },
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
