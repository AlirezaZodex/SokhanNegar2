import 'package:flutter/material.dart';
import '../../shared/widgets/empty_state.dart';

class TemplatesScreen extends StatelessWidget {
  const TemplatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('قالب‌ها')),
      body: const EmptyState(
        icon: Icons.dashboard_customize,
        title: 'قالب‌ها',
        message: 'کتابخانه‌ی قالب‌ها در فاز ۶ اضافه می‌شود.',
      ),
    );
  }
}
