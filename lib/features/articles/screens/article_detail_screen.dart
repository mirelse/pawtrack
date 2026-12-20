import 'package:material_ui/material_ui.dart';
import '../models/article.dart';

class ArticleDetailScreen extends StatelessWidget {
  final String articleId;
  const ArticleDetailScreen({super.key, required this.articleId});

  @override
  Widget build(BuildContext context) {
    final article = demoArticles.cast<Article?>().firstWhere(
          (a) => a?.id == articleId,
          orElse: () => null,
        );

    if (article == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Статья')),
        body: const Center(child: Text('Статья не найдена')),
      );
    }

    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(article.category)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            article.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Время чтения: ${article.readTime}',
            style: TextStyle(color: colors.primary, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 20),
          Text(
            article.content,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
          ),
        ],
      ),
    );
  }
}