import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final bool active;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const CategoryCard({
    super.key,
    required this.category,
    this.active = false,
    required this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: theme.cardTheme.color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: active ? primary : theme.dividerColor,
            width: active ? 2 : 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(active ? 0.15 : 0.07),
              blurRadius: active ? 25 : 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          primary,
                          theme.colorScheme.secondary,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Icon(
                        _iconForCategory(category.icon),
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    category.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.scaffoldBackgroundColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: theme.dividerColor),
                    ),
                    child: Text(
                      '${category.count}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodySmall?.color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (onEdit != null || onDelete != null)
              Positioned(
                top: 6,
                left: 6,
                child: Row(
                  children: [
                    if (onEdit != null)
                      _miniBtn(
                        icon: Icons.edit,
                        color: Colors.orange,
                        onTap: onEdit!,
                      ),
                    if (onDelete != null)
                      _miniBtn(
                        icon: Icons.delete,
                        color: Colors.red,
                        onTap: onDelete!,
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _miniBtn({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 4),
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }

  IconData _iconForCategory(String fontAwesomeClass) {
    const map = {
      'fas fa-list': Icons.list,
      'fas fa-pray': Icons.self_improvement,
      'fas fa-hands-praying': Icons.volunteer_activism,
      'fas fa-book-quran': Icons.menu_book,
      'fas fa-star-and-crescent': Icons.nightlight_round,
      'fas fa-book': Icons.book,
      'fas fa-hand-holding-heart': Icons.favorite,
      'fas fa-heart': Icons.favorite_border,
      'fas fa-mosque': Icons.mosque,
      'fas fa-microphone': Icons.mic,
    };
    return map[fontAwesomeClass] ?? Icons.category;
  }
}
