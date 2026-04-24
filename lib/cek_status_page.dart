import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'api_service.dart';

class CekStatusPage extends StatefulWidget {
  const CekStatusPage({super.key});

  @override
  State<CekStatusPage> createState() => _CekStatusPageState();
}

class _CekStatusPageState extends State<CekStatusPage> {
  final _ticketController = TextEditingController();
  bool _isLoading = false;
  Map<String, dynamic>? _result;
  String? _error;

  // Prices per kg
  final Map<String, int> _prices = {
    'Plastik': 3000,
    'Kertas': 2500,
    'Logam': 8000,
    'Kaca': 1500,
    'Organik': 500,
    'Lainnya': 1000,
  };

  void _handleCek() async {
    final code = _ticketController.text.trim();
    if (code.isEmpty) return;

    setState(() {
      _isLoading = true;
      _error = null;
      _result = null;
    });

    final res = await ApiService.checkTicket(code);

    setState(() {
      _isLoading = false;
      if (res['success']) {
        _result = res['data'];
      } else {
        _error = res['message'] ?? 'Tiket tidak ditemukan';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD8EEFE),
      appBar: AppBar(
        title: const Text('Cek Saldo Tabungan'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3DA9FC).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      'CEK STATUS',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF3DA9FC),
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Cek Status Setoran & Saldo',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF094067),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Masukkan kode tiket setoran Anda untuk melihat status terkini dan informasi tabungan sampah Anda.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(color: const Color(0xFF5F6C7B), height: 1.5),
                  ),
                ],
              ),
            ),

            // Form Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF094067).withOpacity(0.08),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Kode Tiket Setoran',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF094067),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _ticketController,
                      textCapitalization: TextCapitalization.characters,
                      decoration: InputDecoration(
                        hintText: 'Contoh: TKT-2024-000001',
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFF3DA9FC), width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleCek,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3DA9FC),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text('Cek Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Error Display
            if (_error != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4565).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFEF4565).withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Color(0xFFEF4565)),
                      const SizedBox(width: 12),
                      Expanded(child: Text(_error!, style: const TextStyle(color: Color(0xFFEF4565), fontWeight: FontWeight.bold))),
                    ],
                  ),
                ),
              ),

            // Result Display
            if (_result != null) Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildResultCard(),
            ),
            
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    String formattedDate = "-";
    try {
      if (_result!['created_at'] != null) {
        final date = DateTime.parse(_result!['created_at']);
        formattedDate = DateFormat('dd MMM yyyy • HH:mm').format(date);
      }
    } catch (e) {
      debugPrint("Error parsing date: $e");
    }

    String jenis = _result!['jenis_sampah'] ?? 'Lainnya';
    double berat = double.tryParse(_result!['berat'].toString()) ?? 0.0;
    int hargaPerKg = _prices[jenis] ?? 1000;
    int estimatedSaldo = (berat * hargaPerKg).round();

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF094067).withOpacity(0.1),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('KODE TIKET', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF5F6C7B), fontWeight: FontWeight.bold)),
                  Text(_result!['kode_tiket'], style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: const Color(0xFF094067))),
                ],
              ),
              _buildStatusBadge(_result!['status']),
            ],
          ),
          const SizedBox(height: 32),
          
          // Grid-like layout
          _buildInfoRow('Nama Nasabah', _result!['nama'], icon: Icons.person_outline),
          _buildInfoRow('Jenis Sampah', jenis, icon: Icons.recycling_outlined),
          _buildInfoRow('Berat Sampah', '$berat kg', icon: Icons.scale_outlined),
          _buildInfoRow('Waktu Setor', formattedDate, icon: Icons.access_time),
          
          const Divider(height: 48, thickness: 1, color: Color(0xFFE2E8F0)),
          
          // SALDO ESTIMASI (The "Wow" factor)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF34C759).withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF34C759).withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(color: Color(0xFF34C759), shape: BoxShape.circle),
                  child: const Icon(Icons.account_balance_wallet_rounded, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Estimasi Saldo Terbentuk',
                        style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF5F6C7B), fontWeight: FontWeight.w500),
                      ),
                      Text(
                        NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0).format(estimatedSaldo),
                        style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w900, color: const Color(0xFF094067)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          Text(
            '* Saldo akan masuk ke rekening Anda setelah status setoran "Selesai". Harga dapat berubah sesuai kebijakan bank sampah.',
            style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF94A3B8), fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF90B4CE)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF5F6C7B))),
              Text(value, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF094067))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    switch (status.toLowerCase()) {
      case 'selesai': color = const Color(0xFF34C759); break;
      case 'diproses': color = const Color(0xFF3DA9FC); break;
      case 'ditolak': color = const Color(0xFFEF4565); break;
      default: color = const Color(0xFFF2C14E);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(50), border: Border.all(color: color.withOpacity(0.3))),
      child: Text(status.toUpperCase(), style: GoogleFonts.inter(color: color, fontWeight: FontWeight.w800, fontSize: 10, letterSpacing: 0.5)),
    );
  }
}
