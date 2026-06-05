// lib/models/skill.dart

class Skill {
  int? id;
  String title;
  String description;
  String category;

  Skill({
    this.id,
    required this.title,
    required this.description,
    required this.category,
  });

  // Convert Skill → Map (for SQLite insert/update)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
    };
  }

  // Convert Map → Skill (from SQLite read)
  factory Skill.fromMap(Map<String, dynamic> map) {
    return Skill(
      id: map['id'] != null ? map['id'] as int : null,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
    );
  }

  // OPTIONAL: debugging helper
  @override
  String toString() {
    return 'Skill(id: $id, title: $title, category: $category)';
  }
}