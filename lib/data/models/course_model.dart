class Course {
  final String id;
  final String name;
  final int semester;

  Course({required this.id, required this.name, required this.semester});

  // يمكن إضافة fromJson/toJson لاحقاً للتعامل مع Firebase
  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      semester: json['semester'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'semester': semester,
    };
  }
}