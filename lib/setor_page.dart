import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'api_service.dart';

class SetorPage extends StatefulWidget {
  const SetorPage({super.key});

  @override
  State<SetorPage> createState() => _SetorPageState();
}

class _SetorPageState extends State<SetorPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _beratController = TextEditingController();
  final _ketController = TextEditingController();
  String _jenisSampah = 'Plastik';
  bool _isLoading = false;

  final List<String> _listJenis = ['Plastik', 'Kertas', 'Logam', 'Kaca', 'Organik', 'Lainnya'];

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  void _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    final userStr = prefs.getString('user');
    if (userStr != null) {
      final user = jsonDecode(userStr);
      setState(() {
        _namaController.text = user['name'] ?? '';
      });
    }
  }

  void _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    
    final data = {
      'nama': _namaController.text,
      'jenis_sampah': _jenisSampah,
      'berat': double.tryParse(_beratController.text) ?? 0,
      'keterangan': _ketController.text,
    };

    final result = await ApiService.createSetoran(data);
    
    setState(() => _isLoading = false);

    if (result['success']) {
      if (mounted) {
        final kodeTiket = result['data']['kode_tiket'];
        
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text('Setoran Berhasil!'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Simpan kode tiket ini untuk mengecek status setoran Anda:'),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD8EEFE),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SelectableText(
                    kodeTiket ?? '-',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF094067),
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Tutup dialog
                  Navigator.pop(context, true); // Kembali ke halaman sebelumnya
                },
                child: const Text('Tutup & Selesai'),
              ),
            ],
          ),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Gagal menyimpan setoran'),
            backgroundColor: const Color(0xFFEF4565),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD8EEFE),
      appBar: AppBar(
        title: const Text('Isi Form Setoran Online'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // HEADING
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3DA9FC).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    'SETOR SAMPAH',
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
                  'Isi Form Setoran Online',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF094067),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Tidak perlu membuat akun. Isi form berikut, kode tiket setoran akan dikirim otomatis sebagai bukti dan untuk melacak status Anda.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(color: const Color(0xFF5F6C7B), height: 1.5),
                ),
              ],
            ),
            const SizedBox(height: 48),

            // INFO CARDS & FORM
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 700) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 1, child: _buildInfoColumn()),
                      const SizedBox(width: 48),
                      Expanded(flex: 1, child: _buildFormCard()),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildInfoColumn(),
                      const SizedBox(height: 40),
                      _buildFormCard(),
                    ],
                  );
                }
              },
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoColumn() {
    return Column(
      children: [
        _buildInfoItem(
          '💳',
          'Kode Tiket Otomatis',
          'Sistem membuat kode tiket unik setiap kali Anda menyetor. Simpan kode ini untuk cek status.',
        ),
        _buildInfoItem(
          '🔒',
          'Data Aman & Terenkripsi',
          'Seluruh data dikirim dengan aman menggunakan enkripsi standar industri.',
        ),
        _buildInfoItem(
          '📱',
          'Cek Status Kapan Saja',
          'Gunakan kode tiket Anda untuk memantau status setoran di halaman Cek Saldo Tabungan.',
        ),
      ],
    );
  }

  Widget _buildInfoItem(String icon, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF3DA9FC).withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(icon, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: const Color(0xFF094067),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF5F6C7B), height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormCard() {
    return Container(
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
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldLabel('Nama Warga'),
            TextFormField(
              controller: _namaController,
              decoration: _inputDecoration('Masukkan nama lengkap Anda'),
              validator: (value) => value!.isEmpty ? 'Nama harus diisi' : null,
            ),
            const SizedBox(height: 20),

            _buildFieldLabel('Jenis Sampah'),
            DropdownButtonFormField<String>(
              value: _jenisSampah,
              decoration: _inputDecoration('-- Pilih Jenis Sampah --'),
              items: _listJenis.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) => setState(() => _jenisSampah = newValue!),
            ),
            const SizedBox(height: 20),

            _buildFieldLabel('Berat Sampah (kg)'),
            TextFormField(
              controller: _beratController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: _inputDecoration('Contoh: 2.5'),
              validator: (value) => value!.isEmpty ? 'Berat harus diisi' : null,
            ),
            const SizedBox(height: 20),

            _buildFieldLabel('Keterangan'),
            TextFormField(
              controller: _ketController,
              maxLines: 4,
              decoration: _inputDecoration('Deskripsi sampah, kondisi, atau catatan tambahan (opsional)'),
            ),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3DA9FC),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shadowColor: const Color(0xFF3DA9FC).withOpacity(0.3),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        'Kirim Setoran',
                        style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF094067),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.inter(color: const Color(0xFF90B4CE), fontSize: 14),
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
    );
  }
}
