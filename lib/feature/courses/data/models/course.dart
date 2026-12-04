// بيانات المشايخ والكورسات (من content/courses.json على GitHub)
// القراءة متسامحة: أي عنصر ناقص بيتشال بدل ما الشاشة كلها تقع

class CourseCategory {
  const CourseCategory({required this.id, required this.title});
  final String id;
  final String title;

  static CourseCategory? tryParse(Object? json) {
    if (json is! Map) return null;
    final id = json["id"], title = json["title"];
    if (id is! String || title is! String || id.isEmpty) return null;
    return CourseCategory(id: id, title: title);
  }
}

class Scholar {
  const Scholar({
    required this.id,
    required this.name,
    required this.title,
    required this.bio,
    this.channelUrl,
  });
  final String id;
  final String name;
  final String title;
  final String bio;
  final String? channelUrl;

  static Scholar? tryParse(Object? json) {
    if (json is! Map) return null;
    final id = json["id"], name = json["name"];
    if (id is! String || name is! String || id.isEmpty || name.isEmpty) {
      return null;
    }
    return Scholar(
      id: id,
      name: name,
      title: json["title"] as String? ?? "",
      bio: json["bio"] as String? ?? "",
      channelUrl: safeUrl(json["channelUrl"]),
    );
  }
}

class Lesson {
  const Lesson({required this.title, required this.url});
  final String title;
  final String url;

  static Lesson? tryParse(Object? json) {
    if (json is! Map) return null;
    final title = json["title"];
    final url = safeUrl(json["url"]);
    if (title is! String || title.isEmpty || url == null) return null;
    return Lesson(title: title, url: url);
  }
}

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.scholarId,
    required this.category,
    required this.level,
    required this.description,
    required this.lessons,
  });
  final String id;
  final String title;
  final String scholarId;
  final String category;
  final String level;
  final String description;
  final List<Lesson> lessons;

  static Course? tryParse(Object? json) {
    if (json is! Map) return null;
    final id = json["id"], title = json["title"];
    if (id is! String || title is! String || id.isEmpty) return null;
    final lessons = [
      for (final item in json["lessons"] as List? ?? const [])
        ?Lesson.tryParse(item),
    ];
    if (lessons.isEmpty) return null;
    return Course(
      id: id,
      title: title,
      scholarId: json["scholarId"] as String? ?? "",
      category: json["category"] as String? ?? "",
      level: json["level"] as String? ?? "",
      description: json["description"] as String? ?? "",
      lessons: lessons,
    );
  }
}

// بنفتح لينكات https بس (الملف ممكن يتعدل من برة الأبلكيشن)
String? safeUrl(Object? value) {
  if (value is! String) return null;
  final uri = Uri.tryParse(value.trim());
  if (uri == null || uri.scheme != "https" || uri.host.isEmpty) return null;
  return uri.toString();
}
