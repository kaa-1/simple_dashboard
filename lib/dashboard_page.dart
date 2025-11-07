import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  Widget _buildMenuItem(IconData icon, String label, VoidCallback onTap) {
    return SizedBox(
      width: 100,
      height: 100,
      child: Material(
        color: const Color(0xFFC7A17A),
        elevation: 6,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 32, color: const Color(0xFF3E2723)),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: GoogleFonts.nunito(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: const Color(0xFF3E2723),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3E2723),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2B1B0E),
        title: Text(
          'Dashboard',
          style: GoogleFonts.poppins(
            color: const Color(0xFFEDE0D4),
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Color(0xFFEDE0D4)),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tombol Notifikasi ditekan')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner
            Container(
              width: double.infinity,
              height: 200,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(
                  image: AssetImage('assets/banner.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Menu utama
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildMenuItem(Icons.person, 'Profil', () {
                  Navigator.pushNamed(context, '/profile');
                }),
                _buildMenuItem(Icons.list, 'Menu', () {
                  Navigator.pushNamed(context, '/menu');
                }),
                _buildMenuItem(Icons.settings, 'Pengaturan', () {
                  Navigator.pushNamed(context, '/settings');
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
