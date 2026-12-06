import 'package:flutter/material.dart';
import '../../shared/widgets/empty_state.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('پروژه‌ها')),
      body: const EmptyState(
        icon: Icons.folder_open,
        title: 'پروژه‌ها',
        message: 'ذخیره‌ی پروژه‌ها در فاز ۶ اضافه می‌شود.',
      ),
    );
  }
}
