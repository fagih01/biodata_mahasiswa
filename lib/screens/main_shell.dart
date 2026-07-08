import 'package:flutter/material.dart';
import '../widgets/app_bottom_nav.dart';
import 'daftar_mahasiswa_screen.dart';
import 'directory_screen.dart';
import 'tambah_data_mahasiswa_screen.dart';
import 'profil_pengguna_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _goToStudents() => setState(() => _selectedIndex = 0);

  @override
  Widget build(BuildContext context) {
    final screens = [
      const DaftarMahasiswaScreen(),
      const DirectoryScreen(),
      TambahDataMahasiswaScreen(onSaved: _goToStudents),
      const ProfilPenggunaScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: AppBottomNav(
        selectedIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          AppBottomNavItem(icon: Icons.group_outlined, label: 'Students'),
          AppBottomNavItem(icon: Icons.badge_outlined, label: 'Directory'),
          AppBottomNavItem(
              icon: Icons.person_add_alt_1, label: 'Add New'),
          AppBottomNavItem(
              icon: Icons.account_circle_outlined, label: 'Profile'),
        ],
      ),
    );
  }
}
