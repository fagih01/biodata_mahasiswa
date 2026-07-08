import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/student_card.dart';
import 'detail_biodata_screen.dart';

class DaftarMahasiswaScreen extends StatelessWidget {
  const DaftarMahasiswaScreen({super.key});

  static const List<String> _filters = [
    'All Students',
    'Computer Science',
    'Business',
    'Design',
    'Biotechnology',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentProvider>();
    final students = provider.filtered;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.school, color: AppColors.primary),
            SizedBox(width: 8),
            Text(
              'Student Identity',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.surfaceContainerHigh,
              child: const Icon(Icons.person, color: AppColors.primary),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: provider.setQuery,
              decoration: const InputDecoration(
                hintText: 'Search students by name or NIM...',
                prefixIcon: Icon(Icons.search, color: AppColors.outline),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final label = _filters[index];
                final bool active = provider.majorFilter == label;
                return ChoiceChip(
                  label: Text(label),
                  selected: active,
                  onSelected: (_) => provider.setMajorFilter(label),
                  labelStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: active
                        ? AppColors.onSecondaryContainer
                        : AppColors.onSurfaceVariant,
                  ),
                  selectedColor: AppColors.secondaryContainer,
                  backgroundColor: AppColors.surfaceContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide.none,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: students.isEmpty
                ? const Center(
                    child: Text(
                      'Tidak ada mahasiswa ditemukan',
                      style: TextStyle(color: AppColors.outline),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: students.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final student = students[index];
                      return StudentCard(
                        student: student,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  DetailBiodataScreen(student: student),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
