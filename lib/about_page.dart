import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD8EEFE),
      appBar: AppBar(
        title: const Text('Tentang Kami'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image/Icon
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF3DA9FC), Color(0xFF094067)],
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.eco_rounded,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Bank Sampah Digital',
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Solusi Cerdas, Lingkungan Sehat',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSection(
                    'Visi Kami',
                    'Menjadi motor penggerak transformasi pengelolaan sampah berbasis masyarakat yang modern, transparan, dan memberikan manfaat ekonomi nyata bagi setiap warga melalui pemanfaatan teknologi digital.',
                    Icons.visibility_outlined,
                  ),
                  const SizedBox(height: 24),
                  _buildSection(
                    'Misi Kami',
                    '• Mengedukasi masyarakat tentang pentingnya manajemen sampah mandiri.\n'
                        '• Menyediakan platform digital yang memudahkan warga menyetor dan memantau tabungan sampah.\n'
                        '• Mempercepat sirkulasi ekonomi melalui pemilahan sampah yang bernilai jual.',
                    Icons.lightbulb_outline,
                  ),
                  const SizedBox(height: 24),
                  _buildSection(
                    'Bagaimana Kami Bekerja',
                    'Bank Sampah Digital menghubungkan warga dengan pengepul dan industri daur ulang. Setiap sampah yang Anda setor akan ditimbang dan dikonversi menjadi saldo tabungan yang dapat ditarik sewaktu-waktu. Kami memastikan setiap gram sampah Anda tidak terbuang sia-sia.',
                    Icons.loop_rounded,
                  ),
                  const SizedBox(height: 40),

                  // Team Section
                  Text(
                    'Dikelola Oleh',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF094067),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF094067).withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(0xFFD8EEFE),
                          child: Icon(Icons.person, color: Color(0xFF3DA9FC)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tim Bank Sampah Sukaresik',
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Dinas Lingkungan Hidup & Kebersihan',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: const Color(0xFF5F6C7B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: const Color(0xFF3DA9FC), size: 24),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF094067),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          content,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF5F6C7B),
            height: 1.6,
          ),
        ),
      ],
    );
  }
}
