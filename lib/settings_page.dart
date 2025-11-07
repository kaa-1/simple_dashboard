import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3E2723),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2B1B0E),
        title: Text(
          'Pengaturan',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: const Color(0xFFEDE0D4),
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFFEDE0D4)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Edit Profil
            Card(
              color: const Color(0xFFC7A17A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.person, color: Color(0xFF3E2723)),
                title: Text(
                  'Edit Profil',
                  style: GoogleFonts.nunito(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3E2723),
                  ),
                ),
                onTap: () {
                  Navigator.pushNamed(context, '/edit_profile');
                },
              ),
            ),
            const SizedBox(height: 12),

            // Tentang Aplikasi
            Card(
              color: const Color(0xFFC7A17A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.info_outline, color: Color(0xFF3E2723)),
                title: Text(
                  'Tentang Aplikasi',
                  style: GoogleFonts.nunito(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3E2723),
                  ),
                ),
                subtitle: const Text(
                  'Coffee Dashboard v1.0.0\nDibuat oleh Dhani Cahyo Kurnia Afandy',
                  style: TextStyle(color: Color(0xFF3E2723)),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Logout
            Card(
              color: const Color(0xFFC7A17A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.logout, color: Color(0xFF3E2723)),
                title: Text(
                  'Logout',
                  style: GoogleFonts.nunito(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3E2723),
                  ),
                ),
                onTap: () {
                  Navigator.pushReplacementNamed(context, '/');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
