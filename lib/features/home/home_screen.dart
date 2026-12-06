import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/gradient_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _comingSoon(BuildContext context, String what) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$what در فاز بعدی فعال می‌شود.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset('assets/icon/icon.png',
                      width: 48, height: 48),
                ),
                const SizedBox(width: 12),
                const Text('سخن‌نگار',
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 28),
            const Text('سلام 👋',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text(
              'ویدیو را انتخاب کن تا زیرنویس فارسی یا انگلیسی آن بدون اینترنت ساخته شود.',
              style: TextStyle(color: AppColors.textSecondary, height: 1.8),
            ),
            const SizedBox(height: 24),
            GradientButton(
              label: 'پروژه‌ی جدید',
              icon: Icons.add_circle_outline,
              onPressed: () => _comingSoon(context, 'انتخاب ویدیو'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              onPressed: () => _comingSoon(context, 'زیرنویس خودکار'),
              icon: const Icon(Icons.auto_awesome),
              label: const Text('زیرنویس خودکار'),
            ),
            const SizedBox(height: 32),
            const Text('پروژه‌های اخیر',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              height: 200,
              child: const EmptyState(
                icon: Icons.video_library_outlined,
                title: 'هنوز پروژه‌ای نداری',
                message: 'با «پروژه‌ی جدید» اولین ویدیوی خودت را زیرنویس کن.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
