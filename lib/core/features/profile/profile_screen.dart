import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:uni_bridge/core/constants/app_colors.dart';
import 'package:uni_bridge/core/constants/app_text_styles.dart';
import 'package:uni_bridge/core/features/profile/user_provider.dart';
import 'package:uni_bridge/core/providers/settings_provider.dart';
import 'package:uni_bridge/core/widgets/glass_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().current;
    final settings = context.watch<SettingsProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('마이페이지'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [const Color(0xFF1E1E1E), const Color(0xFF121212)]
                : [const Color(0xFFE3F2FD), const Color(0xFFF8F9FA)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileHeader(context, user)
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: 0.3, end: 0),
                const SizedBox(height: 24),
                _buildSettingsSection(context, settings)
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: 0.3, end: 0),
                const SizedBox(height: 24),
                _buildMentorsSection(context)
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: 0.3, end: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, UserProfile user) {
    return GlassCard(
      isDark: Theme.of(context).brightness == Brightness.dark,
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.brandSecondary,
            child: Text(
              user.name[0],
              style: AppTextStyles.h1.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name, style: AppTextStyles.h1),
                const SizedBox(height: 6),
                Text(
                  '${user.university} (${user.role.name.toUpperCase()})',
                  style: AppTextStyles.body.copyWith(color: AppColors.brandPrimary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, SettingsProvider settings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('설정', style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        _buildSettingTile(
          icon: Icons.dark_mode,
          title: '테마 모드',
          trailing: DropdownButton<ThemeMode>(
            value: settings.themeMode,
            items: const [
              DropdownMenuItem(value: ThemeMode.system, child: Text('시스템 기본')),
              DropdownMenuItem(value: ThemeMode.light, child: Text('라이트 모드')),
              DropdownMenuItem(value: ThemeMode.dark, child: Text('다크 모드')),
            ],
            onChanged: (ThemeMode? val) {
              if (val != null) settings.setThemeMode(val);
            },
          ),
        ),
        _buildSettingTile(
          icon: Icons.language,
          title: '언어 설정 (현재: ${settings.locale.languageCode == 'ko' ? '한국어' : 'English'})',
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          onTap: () {
            settings.setLocale(
              settings.locale.languageCode == 'ko'
                  ? const Locale('en')
                  : const Locale('ko'),
            );
          },
        ),
        _buildSettingTile(
          icon: Icons.logout,
          title: '로그아웃',
          iconColor: Colors.redAccent,
          onTap: () {
            // TODO: Реализация выхода
          },
        ),
      ],
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    Color? iconColor,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 1,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: iconColor ?? AppColors.brandPrimary),
        title: Text(title, style: AppTextStyles.body),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }

  Widget _buildMentorsSection(BuildContext context) {
    final mentors = context.watch<UserProvider>().mentors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('내 멘토 목록', style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        if (mentors.isEmpty)
          Text(
            '등록된 멘토가 없습니다.',
            style: AppTextStyles.small.copyWith(color: Colors.grey),
          ).animate().fadeIn(),
        ...mentors.map(
          (mentor) => Card(
            elevation: 2,
            shadowColor: Colors.black12,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFD1E8FF),
                child: Icon(Icons.person, color: AppColors.brandPrimary),
              ),
              title: Text(mentor.name, style: AppTextStyles.body),
              subtitle: Text('${mentor.university} 멘토', style: AppTextStyles.small),
              trailing: const Icon(Icons.message, color: AppColors.brandPrimary),
              onTap: () {
                // TODO: Открытие чата с ментором
              },
            ),
          ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.2, end: 0),
        ),
      ],
    );
  }
}
