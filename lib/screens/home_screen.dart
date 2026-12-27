import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/stat_card.dart';
import '../widgets/category_card.dart';
import '../widgets/work_card.dart';
import 'works_screen.dart';
import 'saved_screen.dart';
import 'loved_screen.dart';
import 'more_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String _selectedCategory = 'all';
  String _searchTerm = '';

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final theme = Theme.of(context);

    final screens = [
      _buildHomeContent(context, app, theme),
      WorksScreen(selectedCategory: _selectedCategory),
      const SavedScreen(),
      const LovedScreen(),
      const MoreScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: const Icon(Icons.directions_boat, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'سَفِينَةُ النَّجَاةِ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  'تطبيق العبادات الشيعي المتكامل',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(app.darkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => app.setDarkMode(!app.darkMode),
          ),
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () =>
                app.setLanguage(app.language == 'ar' ? 'en' : 'ar'),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: theme.textTheme.bodySmall?.color,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.task_alt),
            label: 'الأعمال',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'محفوظة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'معجبة بها',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'المزيد',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent(
    BuildContext context,
    AppProvider app,
    ThemeData theme,
  ) {
    final filteredWorks = app.works.where((w) {
      final matchCat =
          _selectedCategory == 'all' || w.category == _selectedCategory;
      final matchSearch = _searchTerm.isEmpty ||
          w.title.toLowerCase().contains(_searchTerm.toLowerCase()) ||
          w.details.toLowerCase().contains(_searchTerm.toLowerCase());
      return matchCat && matchSearch;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // الإحصائيات
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.95,
          children: [
            StatCard(
              value: '${app.totalWorks}',
              label: 'جميع الأعمال',
              primary: theme.colorScheme.primary,
            ),
            StatCard(
              value: '${app.completedWorks}',
              label: 'مكتملة',
              primary: Colors.green,
            ),
            StatCard(
              value: '${app.savedWorks}',
              label: 'محفوظة',
              primary: Colors.blue,
            ),
            StatCard(
              value: '${app.lovedWorks}',
              label: 'معجبة بها',
              primary: Colors.pink,
            ),
          ],
        ),
        const SizedBox(height: 16),

        // شريط البحث
        TextField(
          decoration: InputDecoration(
            hintText: 'ابحث عن عمل عبادي...',
            prefixIcon: const Icon(Icons.search),
          ),
          onChanged: (v) => setState(() => _searchTerm = v),
        ),
        const SizedBox(height: 16),

        // الأقسام
        Row(
          children: [
            Icon(Icons.layers, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'أقسام العبادات',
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
                color: theme.colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${app.activeCategories.length}',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.85,
          children: app.activeCategories.map((cat) {
            return CategoryCard(
              category: cat,
              active: _selectedCategory == cat.id,
              onTap: () => setState(() => _selectedCategory = cat.id),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),

        // الأعمال
        Row(
          children: [
            Icon(Icons.task, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'أعمالي العبادية',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: theme.textTheme.bodyLarge?.color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        if (filteredWorks.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  Icon(Icons.inbox, size: 70, color: theme.dividerColor),
                  const SizedBox(height: 12),
                  Text(
                    'لا توجد أعمال',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          ...filteredWorks.map((w) => WorkCard(
                work: w,
                categoryName: app.categoryName(w.category),
                formattedDate: app.formatDate(w.date),
                onDelete: () => app.moveToTrash(w.id),
                onEdit: () {},
                onToggleComplete: () => app.toggleStatus(w.id),
                onToggleSave: () => app.toggleSaved(w.id),
                onToggleLove: () => app.toggleLoved(w.id),
              )),

        // آية قرآنية
        Container(
          margin: const EdgeInsets.symmetric(vertical: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.06),
            borderRadius: BorderRadius.circular(16),
            border: Border(
              right: BorderSide(color: theme.colorScheme.primary, width: 4),
            ),
          ),
          child: Text(
            '"${app.randomVerse()}"',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // رسالة تحفيزية
        Container(
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.06),
            borderRadius: BorderRadius.circular(16),
            border: Border(
              right: BorderSide(color: theme.colorScheme.primary, width: 4),
            ),
          ),
          child: Text(
            '"${app.randomMotivation()}"',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
