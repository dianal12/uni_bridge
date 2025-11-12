import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:uni_bridge/core/constants/app_colors.dart';
import 'package:uni_bridge/core/constants/app_text_styles.dart';
import 'package:uni_bridge/core/features/profile/user_provider.dart';

// Импорты экранов
import 'package:uni_bridge/core/features/checklist/checklist_screen.dart';
import 'package:uni_bridge/core/features/community/community_screen.dart';
import 'package:uni_bridge/core/features/resources/resource_screen.dart';
import 'package:uni_bridge/core/features/profile/profile_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().current;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('대시보드'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // 🌈 Градиентный фон
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFB6D0FF),
                  Color(0xFFE6EEFF),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 📱 Основное содержимое
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 👋 Приветствие
                  Text(
                    '환영합니다, ${user.name}님! 🌸',
                    style: AppTextStyles.h1.copyWith(
                      color: AppColors.brandPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 12),
                  Text(
                    '오늘의 진행 상황을 확인해보세요 👇',
                    style: AppTextStyles.body.copyWith(color: Colors.black87),
                  ).animate().fadeIn(duration: 700.ms).slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 24),

                  // 🧩 Карточки-индикаторы
                  Expanded(
                    child: ListView(
                      children: [
                        _DashboardCard(
                          icon: Icons.check_circle,
                          title: '체크리스트',
                          subtitle: '해야 할 일을 관리하세요',
                          color: const Color(0xFF7BA9FF),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const ChecklistScreen()),
                            );
                          },
                        ).animate().fadeIn(duration: 800.ms).slideX(begin: -0.3),

                        const SizedBox(height: 16),

                        _DashboardCard(
                          icon: Icons.group,
                          title: '커뮤니티',
                          subtitle: '학생들과 소통해요',
                          color: const Color(0xFF94E2D5),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const CommunityScreen()),
                            );
                          },
                        ).animate().fadeIn(duration: 900.ms).slideX(begin: 0.3),

                        const SizedBox(height: 16),

                        _DashboardCard(
                          icon: Icons.menu_book,
                          title: '자료실',
                          subtitle: '필요한 자료를 확인하세요',
                          color: const Color(0xFFF8C471),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const ResourceScreen()),
                            );
                          },
                        ).animate().fadeIn(duration: 1000.ms).slideX(begin: -0.3),

                        const SizedBox(height: 16),

                        _DashboardCard(
                          icon: Icons.person,
                          title: '마이페이지',
                          subtitle: '프로필을 관리하세요',
                          color: const Color(0xFFD7BDE2),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const ProfileScreen()),
                            );
                          },
                        ).animate().fadeIn(duration: 1100.ms).slideX(begin: 0.3),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 🪶 Компонент карточки
class _DashboardCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: AppTextStyles.small.copyWith(color: Colors.black54)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.black38),
          ],
        ),
      ),
    );
  }
}
