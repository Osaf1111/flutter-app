class Course {
  final int? id;
  final String title;
  final String description;
  final int userId;

  Course({
    this.id,
    required this.title,
    required this.description,
    this.userId = 1,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['body'] ?? '',
      userId: json['userId'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': description,
      'userId': userId,
    };
  }

  Course copyWith({
    int? id,
    String? title,
    String? description,
    int? userId,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      userId: userId ?? this.userId,
    );
  }
}