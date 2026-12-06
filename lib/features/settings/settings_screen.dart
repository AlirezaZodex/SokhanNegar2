import 'package:flutter/material.dart';
import '../../shared/widgets/empty_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تنظیمات')),
      body: const EmptyState(
        icon: Icons.settings,
        title: 'تنظیمات',
        message: 'تنظیمات برنامه به‌زودی اضافه می‌شود.',
      ),
    );
  }
}
