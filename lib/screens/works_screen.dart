import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/work_card.dart';

class WorksScreen extends StatelessWidget {
  final String selectedCategory;
  const WorksScreen({super.key, this.selectedCategory = 'all'});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final theme = Theme.of(context);

    final works = selectedCategory == 'all'
        ? app.works
        : app.works.where((w) => w.category == selectedCategory).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          selectedCategory == 'all'
              ? 'جميع الأعمال'
              : app.categoryName(selectedCategory),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: theme.textTheme.bodyLarge?.color,
          ),
        ),
        const SizedBox(height: 12),
        if (works.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Text('لا توجد أعمال'),
            ),
          )
        else
          ...works.map((w) => WorkCard(
                work: w,
                categoryName: app.categoryName(w.category),
                formattedDate: app.formatDate(w.date),
                onDelete: () => app.moveToTrash(w.id),
                onEdit: () {},
                onToggleComplete: () => app.toggleStatus(w.id),
                onToggleSave: () => app.toggleSaved(w.id),
                onToggleLove: () => app.toggleLoved(w.id),
              )),
      ],
    );
  }
}
