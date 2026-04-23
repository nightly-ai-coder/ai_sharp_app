class AiTool {
  final String id;
  final String name;
  final String description;
  final int icon;
  final int color;
  final String category;

  AiTool({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.category,
    this.description = '',
  });

  AiTool copyWith({
    String? id,
    String? name,
    String? description,
    int? icon,
    int? color,
    String? category,
  }) {
    return AiTool(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      category: category ?? this.category,
    );
  }
}
