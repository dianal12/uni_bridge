import 'package:flutter/material.dart';
import 'package:uni_bridge/core/constants/app_colors.dart';
import 'package:uni_bridge/core/constants/app_text_styles.dart';
import 'package:uni_bridge/core/widgets/glass_card.dart'; // Предполагаемый импорт

class GlassToastCard extends StatelessWidget {
  final String message;
  const GlassToastCard({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GlassCard(
      isDark: isDark,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.info_outline, size: 20, color: AppColors.brandAccent),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              message,
              style: AppTextStyles.small.copyWith(color: isDark ? Colors.white : Colors.black),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

// Добавим AppStateManager, который необходим для управления тостом
class AppStateManager extends ChangeNotifier {
  String _toastMessage = '';
  String get toastMessage => _toastMessage;

  void showToast(String message) {
    _toastMessage = message;
    notifyListeners();
    Future.delayed(const Duration(seconds: 3), () {
      _toastMessage = '';
      notifyListeners();
    });
  }
}