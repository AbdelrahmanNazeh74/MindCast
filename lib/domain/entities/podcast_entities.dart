enum MediaType { audio, video }

class Episode {
  final String id;
  final String title;
  final String description;
  final String teacherId;
  final String teacherName;
  final String categoryId;
  final String audioUrl;
  final String videoUrl;
  final String thumbnailUrl;
  final Duration duration;
  final DateTime publishedAt;
  final bool isBookmarked;
  final double progress;

  Episode({
    required this.id,
    required this.title,
    required this.description,
    required this.teacherId,
    required this.teacherName,
    required this.categoryId,
    required this.audioUrl,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.duration,
    required this.publishedAt,
    this.isBookmarked = false,
    this.progress = 0.0,
  });
}

class Category {
  final String id;
  final String name;
  final String icon;
  final String color;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

class Teacher {
  final String id;
  final String name;
  final String bio;
  final String imageUrl;

  Teacher({
    required this.id,
    required this.name,
    required this.bio,
    required this.imageUrl,
  });
}

class Series {
  final String id;
  final String title;
  final String description;
  final String teacherId;
  final String thumbnailUrl;

  Series({
    required this.id,
    required this.title,
    required this.description,
    required this.teacherId,
    required this.thumbnailUrl,
  });
}
