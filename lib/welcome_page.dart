import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'cek_status_page.dart';
import 'about_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD8EEFE),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HERO SECTION (Aligned with Shared Image)
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1000),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: child,
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 80, 24, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Badge (Same as image)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3DA9FC).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: const Color(0xFF3DA9FC).withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CircleAvatar(radius: 4, backgroundColor: Color(0xFF3DA9FC)),
                          const SizedBox(width: 8),
                          Text(
                            'Layanan Digital Aktif',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF3DA9FC),
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Title (Same as image)
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.inter(
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFF094067),
                          height: 1.1,
                          letterSpacing: -1.5,
                        ),
                        children: const [
                          TextSpan(text: 'Kelola Sampah Jadi '),
                          TextSpan(
                            text: 'Tabungan',
                            style: TextStyle(color: Color(0xFF3DA9FC)),
                          ),
                          TextSpan(text: ',\nMudah & Bermanfaat'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Subtitle (Same as image)
                    Text(
                      'Warga dapat menyetor sampah, mendapatkan saldo tabungan, dan memantau riwayat setoran secara online dari mana saja.',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF5F6C7B),
                        fontSize: 18,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 48),
                    // Buttons (Same as image)
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        SizedBox(
                          width: 260,
                          child: ElevatedButton(
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterPage())),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF3DA9FC),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 22),
                              elevation: 8,
                              shadowColor: const Color(0xFF3DA9FC).withOpacity(0.5),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text('Mulai Menabung Sekarang', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          ),
                        ),
                        SizedBox(
                          width: 180,
                          child: OutlinedButton(
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginPage())),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF094067),
                              side: const BorderSide(color: Color(0xFF90B4CE), width: 2),
                              padding: const EdgeInsets.symmetric(vertical: 22),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text('Masuk ke Akun', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // ILLUSTRATION AREA (Mismatched SVG mocked with widgets like image)
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1200),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.scale(
                    scale: 0.9 + (0.1 * value),
                    child: child,
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 380,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFF3DA9FC).withOpacity(0.15),
                            const Color(0xFF90B4CE).withOpacity(0.2),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: const Color(0xFF90B4CE).withOpacity(0.4)),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF094067).withOpacity(0.05),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          // Base Ground
                          Positioned(
                            bottom: 20,
                            left: 40,
                            right: 40,
                            child: Container(
                              height: 60,
                              decoration: BoxDecoration(
                                color: const Color(0xFF094067).withOpacity(0.07),
                                borderRadius: const BorderRadius.all(Radius.elliptical(200, 30)),
                              ),
                            ),
                          ),
                          // Mock House & People (Visual anchor similar to image)
                          Center(
                            child: Opacity(
                              opacity: 0.8,
                              child: Icon(Icons.home_work_rounded, size: 180, color: const Color(0xFF094067).withOpacity(0.6)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Float Card 1
                    Positioned(
                      top: 40,
                      left: -10,
                      child: _buildFloatCard('♻️', 'Total Didaur Ulang', '1.240 kg'),
                    ),
                    // Float Card 2
                    Positioned(
                      bottom: 40,
                      right: -10,
                      child: _buildFloatCard('✅', 'Tiket Berhasil', 'TKT-2024-000042', isAccent: true),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 80),

            // GUIDELINES SECTION
            _buildSectionHeader('CARA KERJA', '3 Langkah Mudah'),
            const SizedBox(height: 32),
            _buildStepItem('1', '🗑️', 'Pilah & Setor Sampah', 'Pilah sampah sesuai jenisnya (Plastik, Kertas, Logam, dll), lalu isi form setoran online.'),
            _buildStepItem('2', '💰', 'Dapatkan Saldo Tabungan', 'Petugas menimbang sampah. Saldo ditambahkan otomatis ke rekening Anda.'),
            _buildStepItem('3', '📊', 'Pantau Riwayat', 'Cek status setoran kapan saja melalui halaman Cek Saldo.'),

            const SizedBox(height: 60),

            // STATS SECTION
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: const Color(0xFF094067),
                borderRadius: BorderRadius.circular(32),
              ),
              child: Column(
                children: [
                  Text(
                    'Statistik Bank Sampah',
                    style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    children: [
                      _buildMiniStat('⚖️', '2.480', 'Total Setoran (kg)'),
                      _buildMiniStat('💵', '4,8 Jt', 'Saldo Warga (Rp)'),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Row(
                    children: [
                      _buildMiniStat('♻️', '1.240', 'Didaur Ulang'),
                      _buildMiniStat('🏧', '89', 'Penarikan Saldo'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),

            // FOOTER HELP / CEK SALDO LINK
            Center(
              child: TextButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CekStatusPage())),
                icon: const Icon(Icons.account_balance_wallet_outlined, size: 20),
                label: const Text('Ingin Cek Saldo? Klik Disini', style: TextStyle(fontWeight: FontWeight.bold)),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF3DA9FC),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  backgroundColor: const Color(0xFF3DA9FC).withOpacity(0.1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),

            const SizedBox(height: 100),

            // PREMIUM FOOTER (As Requested)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo & Motto
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: const Color(0xFF3DA9FC), borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.recycling, color: Colors.white, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Bank Sampah Desa', style: GoogleFonts.inter(fontWeight: FontWeight.w900, color: const Color(0xFF094067))),
                          Text('Sukaresik Digital Platform', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF5F6C7B))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  
                  // Link Grids
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFooterTitle('TAUTAN'),
                            _buildFooterLink('Beranda', () {}),
                            _buildFooterLink('Setor Sampah', () {}),
                            _buildFooterLink('Cek Saldo', () {}),
                            _buildFooterLink('Tentang Kami', () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutPage()))),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFooterTitle('SYARAT'),
                            _buildFooterLink('Ketentuan Layanan', () {}),
                            _buildFooterLink('Kebijakan Privasi', () {}),
                            _buildFooterLink('Bantuan (FAQ)', () {}),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  
                  // Contact Info
                  _buildFooterTitle('HUBUNGI KAMI'),
                  const SizedBox(height: 8),
                  Text(
                    'Jl. Raya Sukaresik No. 123, Desa Sukaresik,\nKecamatan Digital, Jawa Barat 40123',
                    style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF5F6C7B), height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.email_outlined, size: 16, color: Color(0xFF3DA9FC)),
                      const SizedBox(width: 8),
                      Text('halo@banksampah-sukaresik.id', style: GoogleFonts.inter(color: const Color(0xFF094067), fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.phone_outlined, size: 16, color: Color(0xFF3DA9FC)),
                      const SizedBox(width: 8),
                      Text('+62 812-3456-7890', style: GoogleFonts.inter(color: const Color(0xFF094067), fontWeight: FontWeight.w600)),
                    ],
                  ),
                  
                  const Divider(height: 80, thickness: 1),
                  
                  // Coptyright
                  Center(
                    child: Text(
                      '© 2026 Bank-Sampah Sukaresik Digital Platform. All rights reserved.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF94A3B8)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildSectionHeader(String label, String title) {
    return Center(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(color: const Color(0xFF3DA9FC).withOpacity(0.1), borderRadius: BorderRadius.circular(50)),
            child: Text(label, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: const Color(0xFF3DA9FC), letterSpacing: 1.2)),
          ),
          const SizedBox(height: 12),
          Text(title, style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w800, color: const Color(0xFF094067))),
        ],
      ),
    );
  }

  Widget _buildStepItem(String num, String icon, String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: const Color(0xFF094067).withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44, height: 44,
            decoration: const BoxDecoration(color: Color(0xFF3DA9FC), shape: BoxShape.circle),
            child: Center(child: Text(num, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w800, fontSize: 16, color: const Color(0xFF094067))),
                const SizedBox(height: 6),
                Text(desc, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF5F6C7B), height: 1.5)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(icon, style: const TextStyle(fontSize: 28)),
        ],
      ),
    );
  }

  Widget _buildMiniStat(String icon, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 12),
          Text(value, style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w900, color: const Color(0xFF3DA9FC))),
          Text(label, textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 12, color: Colors.white.withOpacity(0.6))),
        ],
      ),
    );
  }

  Widget _buildFloatCard(String emoji, String title, String value, {bool isAccent = false}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF094067).withOpacity(0.12), blurRadius: 25, offset: const Offset(0, 12))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: (isAccent ? const Color(0xFF34C759) : const Color(0xFF3DA9FC)).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Text(emoji, style: const TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF5F6C7B))),
              Text(value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: const Color(0xFF094067))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w900, color: const Color(0xFF094067), letterSpacing: 1.5),
      ),
    );
  }

  Widget _buildFooterLink(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          text,
          style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF5F6C7B)),
        ),
      ),
    );
  }
}
