import 'package:flutter/material.dart';
import '../../domain/entities/podcast_entities.dart';

class MiniPlayer extends StatelessWidget {
  final Episode? episode;
  final VoidCallback? onTap;
  
  const MiniPlayer({super.key, this.episode, this.onTap});

  @override
  Widget build(BuildContext context) {
    if (episode == null) return const SizedBox.shrink();

    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 64,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF2C2C2C),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)),
                child: Image.network(episode!.thumbnailUrl, width: 64, height: 64, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(episode!.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(episode!.teacherName, style: const TextStyle(color: Colors.grey, fontSize: 12), maxLines: 1),
                  ],
                ),
              ),
              IconButton(icon: const Icon(Icons.play_arrow), onPressed: () {}),
              IconButton(icon: const Icon(Icons.close), onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
