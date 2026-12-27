class Category {
  final String id;
  final String name;
  final String icon;
  final bool isDefault;
  int count;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    this.isDefault = false,
    this.count = 0,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'isDefault': isDefault,
        'count': count,
      };

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json['id'],
        name: json['name'],
        icon: json['icon'],
        isDefault: json['isDefault'] ?? false,
        count: json['count'] ?? 0,
      );
}
