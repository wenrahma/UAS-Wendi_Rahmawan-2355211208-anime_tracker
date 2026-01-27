import 'package:flutter/material.dart';
import '../models/anime_model.dart';
import '../screens/detail_screen.dart';

class AnimeCard extends StatelessWidget {
  final AnimeModel anime;
  
  const AnimeCard({
    super.key,
    required this.anime,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: Image.network(
          anime.imageUrl,
          width: 50,
          height: 70,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.broken_image);
          },
        ),
        title: Text(
          anime.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              'Episodes: ${anime.episodes ?? '-'}',
              style: const TextStyle(fontSize: 12),
            ),
            Text(
              'Score: ${anime.score ?? '-'}',
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailScreen(animeId: anime.id),
            ),
          );
        },
      ),
    );
  }
}