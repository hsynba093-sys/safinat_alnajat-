import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../theme/app_themes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // المظهر
          Text(
            'المظهر',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: theme.textTheme.bodyLarge?.color,
            ),
          ),
          const SizedBox(height: 12),

          // الوضع الداكن
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.dividerColor, width: 2),
            ),
            child: SwitchListTile(
              title: const Text(
                'الوضع الداكن',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: const Text('تفعيل الوضع الداكن للراحة البصرية'),
              secondary: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.dark_mode, color: Colors.white),
              ),
              value: app.darkMode,
              onChanged: (v) => app.setDarkMode(v),
            ),
          ),

          // اللغة
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.dividerColor, width: 2),
            ),
            child: SwitchListTile(
              title: const Text(
                'اللغة الإنجليزية',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: const Text('تحويل لغة التطبيق إلى الإنجليزية'),
              secondary: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.language, color: Colors.white),
              ),
              value: app.language == 'en',
              onChanged: (v) => app.setLanguage(v ? 'en' : 'ar'),
            ),
          ),

          const SizedBox(height: 20),

          // الثيمات
          Text(
            'الثيمات الأسطورية',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: theme.textTheme.bodyLarge?.color,
            ),
          ),
          const SizedBox(height: 12),

          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: AppTheme.legendaryThemes.entries.map((e) {
              final active = app.theme == e.key;
              final color = e.value[0];
              return GestureDetector(
                onTap: () => app.setTheme(e.key),
                child: Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: active
                              ? theme.colorScheme.tertiary
                              : Colors.transparent,
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: active
                          ? const Icon(Icons.check, color: Colors.white)
                          : null,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppTheme.themeTitles[e.key] ?? e.key,
                      style: const TextStyle(fontSize: 10),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary,
                  theme.colorScheme.secondary,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'سفينة النجاة',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'تطبيق متكامل لتنظيم العبادات الشيعية، مستوحى من حديث النبي محمد (ص): "مثل أهل بيتي فيكم كسفينة نوح، من ركبها نجا ومن تخلف عنها غرق"',
                  style: TextStyle(color: Colors.white, fontSize: 13, height: 1.6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
