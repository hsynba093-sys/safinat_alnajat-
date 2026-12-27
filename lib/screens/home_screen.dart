import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/stat_card.dart';
import '../widgets/work_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('سفينة النجاة'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: StatCard(
                  value: '${app.totalWorks}',
                  label: 'الكل',
                  primary: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: StatCard(
                  value: '${app.completedWorks}',
                  label: 'مكتملة',
                  primary: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...app.works.map((w) => WorkCard(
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
      ),
    );
  }
}
