import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/category.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الأقسام'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'الأقسام النشطة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: theme.textTheme.bodyLarge?.color,
            ),
          ),
          const SizedBox(height: 12),
          ...app.activeCategories.map((cat) => _categoryTile(
                context,
                app,
                theme,
                cat,
              )),
          const SizedBox(height: 20),
          if (app.deletedCategories.isNotEmpty) ...[
            Text(
              'الأقسام المحذوفة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: theme.textTheme.bodyLarge?.color,
              ),
            ),
            const SizedBox(height: 12),
            ...app.deletedCategories.map((cat) => _deletedTile(
                  context,
                  app,
                  theme,
                  cat,
                )),
          ],
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => _showAddDialog(context, app),
            icon: const Icon(Icons.add),
            label: const Text('إضافة قسم جديد'),
          ),
        ],
      ),
    );
  }

  Widget _categoryTile(
    BuildContext context,
    AppProvider app,
    ThemeData theme,
    Category cat,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor, width: 2),
      ),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.category, color: Colors.white),
        ),
        title: Text(
          cat.name,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Text('${cat.count} عمل'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!cat.isDefault)
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.orange),
                onPressed: () => _showEditDialog(context, app, cat),
              ),
            if (!cat.isDefault)
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => app.deleteCategory(cat.id),
              ),
          ],
        ),
      ),
    );
  }

  Widget _deletedTile(
    BuildContext context,
    AppProvider app,
    ThemeData theme,
    Category cat,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.withOpacity(0.5), width: 2),
      ),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        title: Text(cat.name),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.restore, color: Colors.green),
              onPressed: () => app.restoreDeletedCategory(cat.id),
            ),
            IconButton(
              icon: const Icon(Icons.delete_forever, color: Colors.red),
              onPressed: () => app.deleteCategoryPermanently(cat.id),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddDialog(BuildContext context, AppProvider app) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('إضافة قسم جديد'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'اسم القسم'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                app.addCategory(controller.text.trim(), 'fas fa-pray');
                Navigator.pop(context);
              }
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(
    BuildContext context,
    AppProvider app,
    Category cat,
  ) {
    final controller = TextEditingController(text: cat.name);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('تعديل القسم'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'اسم القسم'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                app.updateCategory(cat.id, controller.text.trim(), cat.icon);
                Navigator.pop(context);
              }
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
}
