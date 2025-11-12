import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:uni_bridge/core/constants/app_colors.dart';
import 'package:uni_bridge/core/constants/app_text_styles.dart';
import 'package:uni_bridge/core/features/resources/resource_provider.dart';

class ResourceScreen extends StatelessWidget {
  const ResourceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resourceProvider = context.read<ResourceProvider>();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('자료실'),
          bottom: TabBar(
            tabs: [
              Tab(
                text: '필수 가이드 (${resourceProvider.articles.length})',
                icon: const Icon(Icons.article),
              ),
              Tab(
                text: '외부 링크 (${resourceProvider.resources.length})',
                icon: const Icon(Icons.link),
              ),
            ],
            indicatorColor: Colors.white,
          ),
        ),
        body: const TabBarView(
          children: [
            _ArticleListView(),
            _LinkListView(),
          ],
        ),
      ),
    );
  }
}

class _ArticleListView extends StatefulWidget {
  const _ArticleListView();

  @override
  State<_ArticleListView> createState() => _ArticleListViewState();
}

class _ArticleListViewState extends State<_ArticleListView> {
  String? _selectedArticleTitle;

  @override
  Widget build(BuildContext context) {
    final articles = context.watch<ResourceProvider>().articles;

    return SingleChildScrollView(
      child: ExpansionPanelList(
        animationDuration: const Duration(milliseconds: 500),
        dividerColor: Colors.grey.shade200,
        expansionCallback: (int index, bool isExpanded) {
          setState(() {
            _selectedArticleTitle = isExpanded ? null : articles[index].title;
          });
        },
        children: articles.map<ExpansionPanel>((article) {
          final isExpanded = article.title == _selectedArticleTitle;
          return ExpansionPanel(
            backgroundColor: isExpanded
                ? AppColors.brandPrimary.withOpacity(0.05)
                : null,
            headerBuilder: (BuildContext context, bool isExpanded) {
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ArticleDetailScreen(article: article),
                    ),
                  );
                },
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    children: [
                      Icon(article.icon, color: AppColors.brandPrimary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              article.title,
                              style: AppTextStyles.body.copyWith(
                                fontWeight: isExpanded
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              article.brief,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.small
                                  .copyWith(color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        article.category,
                        style: AppTextStyles.small.copyWith(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              );
            },
            body: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Text(
                article.content,
                style: AppTextStyles.small.copyWith(height: 1.5),
              ),
            ),
            isExpanded: isExpanded,
            canTapOnHeader: true,
          );
        }).toList(),
      ),
    );
  }
}

class _LinkListView extends StatelessWidget {
  const _LinkListView();

  @override
  Widget build(BuildContext context) {
    final resources = context.watch<ResourceProvider>().resources;

    return ListView.builder(
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final resource = resources[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: ListTile(
            leading: Icon(resource.icon, color: AppColors.brandAccent),
            title: Text(resource.title, style: AppTextStyles.body),
            subtitle: Text(resource.description,
                maxLines: 2, overflow: TextOverflow.ellipsis),
            trailing: const Icon(Icons.open_in_new),
            onTap: () async {
              final url = Uri.parse(resource.link);
              if (await canLaunchUrl(url)) {
                await launchUrl(url, mode: LaunchMode.externalApplication);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('링크를 열 수 없습니다.')),
                );
              }
            },
          ),
        );
      },
    );
  }
}

/// 📄 Новый экран для отображения полной статьи
class ArticleDetailScreen extends StatelessWidget {
  final dynamic article; // Можно заменить на конкретную модель, если есть тип

  const ArticleDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(article.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(article.icon, color: AppColors.brandPrimary),
                const SizedBox(width: 8),
                Text(
                  article.category,
                  style: AppTextStyles.small.copyWith(color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              article.title,
              style: AppTextStyles.h1.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  article.content,
                  style: AppTextStyles.body.copyWith(height: 1.6),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
