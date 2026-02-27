import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/podcast_entities.dart';
import 'package:go_router/go_router.dart';

class TeacherCard extends StatelessWidget {
  final Teacher teacher;
  const TeacherCard({super.key, required this.teacher});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/teacher/${teacher.id}'),
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: CachedNetworkImageProvider(teacher.imageUrl),
            ),
            const SizedBox(height: 8),
            Text(
              teacher.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
