import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:uni_bridge/core/constants/app_colors.dart';
import 'package:uni_bridge/core/constants/app_text_styles.dart';
import 'package:uni_bridge/core/features/checklist/checklist_provider.dart';
import 'package:uni_bridge/core/utils/date_formatter.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChecklistProvider>();
    final completedCount = provider.tasks.where((t) => t.isCompleted).length;
    final totalCount = provider.tasks.length;

    final double progress = totalCount > 0 ? completedCount / totalCount : 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        title: const Text('필수 체크리스트'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // 🌈 Градиентный блок с прогрессом
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF93C5FD), Color(0xFF3B82F6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('나의 준비 현황', style: AppTextStyles.h2.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  backgroundColor: Colors.white24,
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                const SizedBox(height: 8),
                Text(
                  '${totalCount}개 중 ${completedCount}개 완료! (${(progress * 100).toStringAsFixed(0)}%)',
                  style: AppTextStyles.small.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 📋 Список задач
          Expanded(
            child: totalCount == 0
                ? Center(
                    child: Text('아직 등록된 체크리스트가 없습니다.', style: AppTextStyles.body.copyWith(color: Colors.grey)),
                  ).animate().fadeIn()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: provider.tasks.length,
                    itemBuilder: (context, index) {
                      final task = provider.tasks[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 2,
                        shadowColor: Colors.black12,
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: Checkbox(
                            value: task.isCompleted,
                            activeColor: AppColors.brandPrimary,
                            onChanged: (val) => provider.toggle(index),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          ),
                          title: Text(
                            task.title,
                            style: task.isCompleted
                                ? AppTextStyles.body.copyWith(
                                    decoration: TextDecoration.lineThrough,
                                    color: Colors.grey,
                                  )
                                : AppTextStyles.body.copyWith(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.brandAccent.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      task.category,
                                      style: AppTextStyles.small.copyWith(color: AppColors.brandAccent),
                                    ),
                                  ),
                                  if (task.dueDate != null)
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Text(
                                        'D-Day: ${formatDate(task.dueDate!)}',
                                        style: AppTextStyles.small.copyWith(color: Colors.redAccent),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                          trailing: task.resourceLink != null
                              ? IconButton(
                                  icon: const Icon(Icons.link, color: AppColors.brandPrimary),
                                  onPressed: () {
                                    // TODO: 링크 열기
                                  },
                                )
                              : null,
                        ),
                      ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0);
                    },
                  ),
          ),
        ],
      ),

      // ➕ Плавающая кнопка добавления
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.brandPrimary,
        onPressed: () {
          // TODO: Add new task
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('새 항목 추가', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
