import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3E2723),
      appBar: AppBar(
        title: Text(
          'Profil',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: const Color(0xFFEDE0D4),
          ),
        ),
        backgroundColor: const Color(0xFF2B1B0E),
        iconTheme: const IconThemeData(color: Color(0xFFEDE0D4)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 40),

            // Avatar
            const CircleAvatar(
              radius: 55,
              backgroundImage: AssetImage('assets/avatar.png'),
              backgroundColor: Color(0xFFEDE0D4),
            ),
            const SizedBox(height: 16),

            // Nama
            Text(
              'Martin',
              style: GoogleFonts.nunito(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFEDE0D4),
              ),
            ),
            const SizedBox(height: 8),

            // Email
            Text(
              'Martin@gmail.com',
              style: GoogleFonts.nunito(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 24),

            // NIM - Prodi - Semester
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF4E342E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildInfoItem('ID', '1234567890'),
                  _buildDivider(),
                  _buildInfoItem('Prodi', 'Informatika'),
                  _buildDivider(),
                  _buildInfoItem('Semester', '5'),
                ],
              ),
            ),

            const Spacer(),

            // Tombol kembali
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC7A17A),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                child: Text(
                  'Kembali ke Dashboard',
                  style: GoogleFonts.nunito(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3E2723),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: GoogleFonts.nunito(
            fontWeight: FontWeight.bold,
            fontSize: 13,
            color: const Color(0xFFEDE0D4),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: GoogleFonts.nunito(
            fontSize: 13,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 28,
      color: Colors.white24,
    );
  }
}
