import 'package:flutter/material.dart';
import '../../domain/entities/podcast_entities.dart';
import 'package:go_router/go_router.dart';

class CategoryChip extends StatelessWidget {
  final Category category;
  const CategoryChip({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/category/${category.id}?name=${category.name}'),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Color(int.parse(category.color)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(_getIcon(category.icon), size: 18, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              category.name,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'menu_book': return Icons.menu_book;
      case 'child_care': return Icons.child_care;
      case 'gavel': return Icons.gavel;
      case 'history_edu': return Icons.history_edu;
      case 'speed': return Icons.speed;
      case 'family_restroom': return Icons.family_restroom;
      default: return Icons.category;
    }
  }
}
