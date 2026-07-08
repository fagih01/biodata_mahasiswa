import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ProfilPenggunaScreen extends StatelessWidget {
  const ProfilPenggunaScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          // Identity header card
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              border: Border.all(color: AppColors.outlineVariant),
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.05),
                  blurRadius: 10,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                Container(
                  height: 64,
                  width: double.infinity,
                  color: AppColors.primary,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Transform.translate(
                        offset: const Offset(0, -32),
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: AppColors.surface, width: 4),
                            color: AppColors.surfaceContainerHigh,
                          ),
                          child: const Icon(Icons.person,
                              size: 32, color: AppColors.primary),
                        ),
                      ),
                      Transform.translate(
                        offset: const Offset(0, -20),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'Alex Thompson',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Computer Science • Senior Year',
                                    style: TextStyle(
                                        color: AppColors.onSurfaceVariant,
                                        fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.secondaryContainer,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'ADMIN',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSecondaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: const [
                          Icon(Icons.badge_outlined,
                              size: 14, color: AppColors.onSurfaceVariant),
                          SizedBox(width: 6),
                          Text(
                            'ID: 2024-8842-AX',
                            style: TextStyle(
                              fontSize: 11,
                              letterSpacing: 0.6,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const _SectionLabel('ACCOUNT SETTINGS'),
          _SettingsGroup(items: [
            _SettingsItem(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              subtitle: 'Push, Email & Alerts',
            ),
            _SettingsItem(
              icon: Icons.language_outlined,
              title: 'Language',
              subtitle: 'Bahasa Indonesia',
            ),
            _SettingsItem(
              icon: Icons.security_outlined,
              title: 'Security',
              subtitle: 'Two-Factor Authentication',
            ),
          ]),
          const SizedBox(height: 20),

          const _SectionLabel('SUPPORT & INFO'),
          _SettingsGroup(items: [
            _SettingsItem(
              icon: Icons.help_outline,
              title: 'Help Center',
              subtitle: 'FAQ and Support Chat',
            ),
            _SettingsItem(
              icon: Icons.info_outline,
              title: 'About',
              subtitle: 'Version 1.0.0',
            ),
          ]),
          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => _confirmLogout(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Logout',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Yakin ingin keluar dari akun ini?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Logout', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: AppColors.secondary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _SettingsItem {
  final IconData icon;
  final String title;
  final String subtitle;
  _SettingsItem({required this.icon, required this.title, required this.subtitle});
}

class _SettingsGroup extends StatelessWidget {
  final List<_SettingsItem> items;
  const _SettingsGroup({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          return Column(
            children: [
              ListTile(
                onTap: () {},
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item.icon, color: AppColors.primary, size: 20),
                ),
                title: Text(item.title,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(item.subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.onSurfaceVariant)),
                trailing: const Icon(Icons.chevron_right,
                    color: AppColors.outlineVariant),
              ),
              if (index != items.length - 1)
                const Divider(height: 1, color: AppColors.outlineVariant),
            ],
          );
        }),
      ),
    );
  }
}
