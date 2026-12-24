import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ColoredBox(
          color: brandColor,
          child: const SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 20, 16, 20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: brandColor, size: 32),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pelanggan Demo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Akun contoh untuk UAS',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _ProfileTile(
          icon: Icons.receipt_long,
          title: 'Pesanan saya',
          onTap: () => _showSkeleton(context, 'Daftar pesanan masih kerangka.'),
        ),
        _ProfileTile(
          icon: Icons.location_on_outlined,
          title: 'Alamat pengiriman',
          subtitle: 'Kebun Demo, Jawa Tengah',
          onTap: () => _showSkeleton(context, 'Form alamat masih kerangka.'),
        ),
        _ProfileTile(
          icon: Icons.help_outline,
          title: 'Bantuan',
          onTap: () => _showSkeleton(context, 'Pusat bantuan masih kerangka.'),
        ),
        _ProfileTile(
          icon: Icons.logout,
          title: 'Keluar',
          onTap: () => _showSkeleton(context, 'Login belum dibuat. Ini masih akun demo.'),
        ),
      ],
    );
  }

  void _showSkeleton(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: ListTile(
        leading: Icon(icon, color: brandColor),
        title: Text(title),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
