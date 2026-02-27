import '../../domain/entities/podcast_entities.dart';

class EpisodeModel extends Episode {
  EpisodeModel({
    required super.id,
    required super.title,
    required super.description,
    required super.teacherId,
    required super.teacherName,
    required super.categoryId,
    required super.audioUrl,
    required super.videoUrl,
    required super.thumbnailUrl,
    required super.duration,
    required super.publishedAt,
    super.isBookmarked,
    super.progress,
  });

  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      teacherId: json['teacherId'],
      teacherName: json['teacherName'],
      categoryId: json['categoryId'],
      audioUrl: json['audioUrl'],
      videoUrl: json['videoUrl'],
      thumbnailUrl: json['thumbnailUrl'],
      duration: Duration(seconds: json['durationSeconds']),
      publishedAt: DateTime.parse(json['publishedAt']),
      isBookmarked: json['isBookmarked'] ?? false,
      progress: (json['progress'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'teacherId': teacherId,
      'teacherName': teacherName,
      'categoryId': categoryId,
      'audioUrl': audioUrl,
      'videoUrl': videoUrl,
      'thumbnailUrl': thumbnailUrl,
      'durationSeconds': duration.inSeconds,
      'publishedAt': publishedAt.toIso8601String(),
      'isBookmarked': isBookmarked,
      'progress': progress,
    };
  }

  Episode toEntity() {
    return Episode(
      id: id,
      title: title,
      description: description,
      teacherId: teacherId,
      teacherName: teacherName,
      categoryId: categoryId,
      audioUrl: audioUrl,
      videoUrl: videoUrl,
      thumbnailUrl: thumbnailUrl,
      duration: duration,
      publishedAt: publishedAt,
      isBookmarked: isBookmarked,
      progress: progress,
    );
  }
}

class CategoryModel extends Category {
  CategoryModel({
    required super.id,
    required super.name,
    required super.icon,
    required super.color,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
      color: json['color'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'color': color,
      };
}

class TeacherModel extends Teacher {
  TeacherModel({
    required super.id,
    required super.name,
    required super.bio,
    required super.imageUrl,
  });

  factory TeacherModel.fromJson(Map<String, dynamic> json) {
    return TeacherModel(
      id: json['id'],
      name: json['name'],
      bio: json['bio'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'bio': bio,
        'imageUrl': imageUrl,
      };
}

class SeriesModel extends Series {
  SeriesModel({
    required super.id,
    required super.title,
    required super.description,
    required super.teacherId,
    required super.thumbnailUrl,
  });

  factory SeriesModel.fromJson(Map<String, dynamic> json) {
    return SeriesModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      teacherId: json['teacherId'],
      thumbnailUrl: json['thumbnailUrl'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'teacherId': teacherId,
        'thumbnailUrl': thumbnailUrl,
      };
}
