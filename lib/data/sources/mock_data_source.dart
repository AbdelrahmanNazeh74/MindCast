

class MockDataSource {
  Future<List<Map<String, dynamic>>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {'id': '1', 'name': 'Quran', 'icon': 'menu_book', 'color': '0xFF4CAF50'},
      {'id': '2', 'name': 'Tarbiya', 'icon': 'child_care', 'color': '0xFFFF9800'},
      {'id': '3', 'name': 'Fiqh', 'icon': 'gavel', 'color': '0xFF2196F3'},
      {'id': '4', 'name': 'Seerah', 'icon': 'history_edu', 'color': '0xFF9C27B0'},
      {'id': '5', 'name': 'Productivity', 'icon': 'speed', 'color': '0xFFE91E63'},
      {'id': '6', 'name': 'Parenting', 'icon': 'family_restroom', 'color': '0xFF00BCD4'},
    ];
  }

  Future<List<Map<String, dynamic>>> getTeachers() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': 't1',
        'name': 'Dr. Yasir Qadhi',
        'bio': 'American Muslim scholar and theologian.',
        'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6_X_X_X_X_X_X_X_X_X_X_X_X_X_X_X_X&usqp=CAU',
      },
      {
        'id': 't2',
        'name': 'Sheikh Omar Suleiman',
        'bio': 'American Muslim scholar, civil rights activist, teacher, and speaker.',
        'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6_X_X_X_X_X_X_X_X_X_X_X_X_X_X_X_X&usqp=CAU',
      },
    ];
  }

  Future<List<Map<String, dynamic>>> getEpisodes() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': 'e1',
        'title': 'The Importance of Seerah',
        'description': 'Exploring why studying the life of the Prophet (PBUH) is crucial today.',
        'teacherId': 't1',
        'teacherName': 'Dr. Yasir Qadhi',
        'categoryId': '4',
        'audioUrl': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
        'videoUrl': 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        'thumbnailUrl': 'https://picsum.photos/seed/e1/400/200',
        'durationSeconds': 1800,
        'publishedAt': '2023-10-01T10:00:00Z',
      },
      {
        'id': 'e2',
        'title': 'Parenting in the Digital Age',
        'description': 'How to guide children through the challenges of social media and technology.',
        'teacherId': 't2',
        'teacherName': 'Sheikh Omar Suleiman',
        'categoryId': '6',
        'audioUrl': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
        'videoUrl': 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
        'thumbnailUrl': 'https://picsum.photos/seed/e2/400/200',
        'durationSeconds': 2400,
        'publishedAt': '2023-10-05T14:30:00Z',
      },
    ];
  }

  Future<List<Map<String, dynamic>>> getFeatured() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': 'e1',
        'title': 'The Importance of Seerah',
        'description': 'Exploring why studying the life of the Prophet (PBUH) is crucial today.',
        'teacherId': 't1',
        'teacherName': 'Dr. Yasir Qadhi',
        'categoryId': '4',
        'audioUrl': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
        'videoUrl': 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        'thumbnailUrl': 'https://picsum.photos/seed/e1/400/200',
        'durationSeconds': 1800,
        'publishedAt': '2023-10-01T10:00:00Z',
      },
    ];
  }
}
