import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/main_nav_bar.dart';
import '../models/article.dart';

class ArticlesScreen extends StatefulWidget {
  const ArticlesScreen({super.key});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  String _selectedCategory = 'Все';
  String _searchQuery = '';

  final _categories = const ['Все', 'Питание', 'Здоровье', 'Уход', 'Воспитание'];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final filtered = demoArticles.where((a) {
      final matchesCategory = _selectedCategory == 'Все' || a.category == _selectedCategory;
      final matchesSearch = a.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          a.summary.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Справочник')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Поиск статей...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _searchQuery = v),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: _categories
                  .map((c) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(c),
                          selected: _selectedCategory == c,
                          onSelected: (_) => setState(() => _selectedCategory = c),
                        ),
                      ))
                  .toList(),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('Статьи не найдены'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (_, index) {
                      final article = filtered[index];
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(14),
                          title: Text(article.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 6),
                              Text(article.summary),
                              const SizedBox(height: 8),
                              Text(
                                '${article.category} • ${article.readTime}',
                                style: TextStyle(fontSize: 12, color: colors.primary, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/articles/${article.id}'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: const MainNavBar(currentIndex: 2),
    );
  }
}