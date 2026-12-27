import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/work_card.dart';

class LovedScreen extends StatefulWidget {
  const LovedScreen({super.key});

  @override
  State<LovedScreen> createState() => _LovedScreenState();
}

class _LovedScreenState extends State<LovedScreen> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final theme = Theme.of(context);

    var works = app.works.where((w) => w.loved).toList();
    if (_filter != 'all') {
      works = works.where((w) => w.status == _filter).toList();
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Icon(Icons.favorite, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'الأعمال المعجبة بها',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: theme.textTheme.bodyLarge?.color,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.pink.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${works.length}',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Colors.pink,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _filterChip('all', 'الكل', theme),
            const SizedBox(width: 8),
            _filterChip('completed', 'مكتملة', theme),
            const SizedBox(width: 8),
            _filterChip('in-progress', 'قيد الإنجاز', theme),
          ],
        ),
        const SizedBox(height: 16),
        if (works.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  Icon(Icons.favorite_border, size: 70, color: theme.dividerColor),
                  const SizedBox(height: 12),
                  Text(
                    'لا توجد أعمال معجبة بها',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'يمكنك الإعجاب بالأعمال بالنقر على زر الإعجاب في أي عمل',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: theme.textTheme.bodySmall?.color),
                  ),
                ],
              ),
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

  Widget _filterChip(String value, String label, ThemeData theme) {
    final active = _filter == value;
    return GestureDetector(
      onTap: () => setState(() => _filter = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? theme.colorScheme.primary : theme.cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: theme.dividerColor),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: active ? Colors.white : theme.textTheme.bodyMedium?.color,
          ),
        ),
      ),
    );
  }
}
