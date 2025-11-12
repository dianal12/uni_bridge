import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:uni_bridge/core/constants/app_colors.dart';
import 'package:uni_bridge/core/constants/app_text_styles.dart';
import 'package:uni_bridge/core/features/community/community_provider.dart';
import 'package:uni_bridge/core/utils/date_formatter.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CommunityProvider>();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('커뮤니티'),
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFF8F9FA)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "안녕하세요 👋\n오늘도 새로운 소식을 나눠볼까요?",
                    style: AppTextStyles.h1.copyWith(color: AppColors.brandPrimary),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: 0.3, end: 0),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: provider.posts.length,
                  itemBuilder: (context, index) {
                    final post = provider.posts[index];
                    return PostCard(post: post, index: index)
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.2, end: 0);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showPostCreationModal(context, provider),
        label: const Text('글쓰기'),
        icon: const Icon(Icons.edit),
        backgroundColor: AppColors.brandPrimary,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
    );
  }

  void _showPostCreationModal(BuildContext context, CommunityProvider provider) {
    String content = '';
    String category = '자유게시판';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 50,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text('새 글 작성', style: AppTextStyles.h2),
                const SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(
                    labelText: '카테고리',
                    border: OutlineInputBorder(),
                  ),
                  items: ['자유게시판', '학업/시험', '생활/숙소', '비자/서류']
                      .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                      .toList(),
                  onChanged: (value) => category = value ?? category,
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: const InputDecoration(
                    labelText: '내용을 작성해주세요.',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 5,
                  onChanged: (value) => content = value,
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  icon: const Icon(Icons.send_rounded),
                  label: const Text('등록'),
                  onPressed: () {
                    if (content.isNotEmpty) {
                      provider.addPost('익명 사용자', content, category);
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brandPrimary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class PostCard extends StatelessWidget {
  final CommunityPost post;
  final int index;

  const PostCard({super.key, required this.post, required this.index});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CommunityProvider>();

    return Card(
      elevation: 3,
      shadowColor: Colors.black12,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🟣 Верхняя часть карточки
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.brandSecondary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(post.category,
                      style: AppTextStyles.small.copyWith(color: AppColors.brandSecondary)),
                ),
                Text(formatTimeAgo(post.createdAt),
                    style: AppTextStyles.small.copyWith(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 10),
            Text(post.content, style: AppTextStyles.body),
            const SizedBox(height: 12),
            // 🩵 Нижняя панель лайков и комментариев
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.thumb_up_alt_outlined, size: 20),
                  color: AppColors.brandPrimary,
                  onPressed: () => provider.likePost(index),
                ),
                Text(post.likes.toString(), style: AppTextStyles.small),
                const SizedBox(width: 10),
                const Icon(Icons.comment_outlined, size: 20, color: AppColors.brandPrimary),
                Text(post.comments.length.toString(), style: AppTextStyles.small),
              ],
            ),
            if (post.comments.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Column(
                  children: post.comments.map((c) => _buildComment(c)).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildComment(CommunityComment comment) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, left: 8),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${comment.author} • ${formatTimeAgo(comment.createdAt)}',
                style: AppTextStyles.small.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(comment.content, style: AppTextStyles.small),
          ],
        ),
      ),
    );
  }
}
