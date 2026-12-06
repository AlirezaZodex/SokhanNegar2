import 'package:flutter/material.dart';
import '../../shared/widgets/empty_state.dart';

class FontStudioScreen extends StatelessWidget {
  const FontStudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('استودیوی فونت')),
      body: const EmptyState(
        icon: Icons.text_fields,
        title: 'استودیوی فونت',
        message: 'مدیریت فونت و افکت‌ها در فاز ۵ اضافه می‌شود.',
      ),
    );
  }
}
