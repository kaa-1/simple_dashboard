import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFFEDE0D4)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Menu Kopi',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: const Color(0xFFEDE0D4),
            fontSize: 18,
          ),
        ),
        backgroundColor: const Color(0xFF2B1B0E),
      ),
      backgroundColor: const Color(0xFF3E2723),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: const Color(0xFFC7A17A),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: const Icon(Icons.local_cafe, color: Color(0xFF3E2723)),
              title: Text(
                'Espresso',
                style: GoogleFonts.nunito(
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF3E2723),
                ),
              ),
              subtitle: const Text('Kopi hitam kuat dan pekat.'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFFC7A17A),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: const Icon(Icons.coffee, color: Color(0xFF3E2723)),
              title: Text(
                'Cappuccino',
                style: GoogleFonts.nunito(
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF3E2723),
                ),
              ),
              subtitle: const Text('Perpaduan espresso dan susu lembut.'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFFC7A17A),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: const Icon(Icons.local_drink, color: Color(0xFF3E2723)),
              title: Text(
                'Latte',
                style: GoogleFonts.nunito(
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF3E2723),
                ),
              ),
              subtitle: const Text('Kopi susu ringan dan creamy.'),
            ),
          ),
        ],
      ),
    );
  }
}
