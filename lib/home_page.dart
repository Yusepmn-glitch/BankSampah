import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';
import 'login_page.dart';
import 'setor_page.dart';
import 'admin_dashboard_page.dart';
import 'about_page.dart';
import 'cek_status_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> _riwayat = [];
  bool _isLoading = true;
  String _userName = "Warga";
  bool _isAdmin = false;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    final prefs = await SharedPreferences.getInstance();
    final userStr = prefs.getString('user');
    if (userStr != null) {
      final user = jsonDecode(userStr);
      setState(() {
        _userName = user['name'] ?? 'Warga';
        // Admin check berdasarkan role di Supabase
        _isAdmin = user['role'] == 'admin';
      });
    }

    setState(() => _isLoading = true);
    final result = await ApiService.getSetoran();
    if (result['success']) {
      setState(() {
        _riwayat = result['data'];
      });
    }
    setState(() => _isLoading = false);
  }

  void _handleLogout() async {
    await ApiService.logout();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD8EEFE),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF3DA9FC), Color(0xFF094067)],
                ),
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Color(0xFF094067), size: 40),
              ),
              accountName: Text(
                _userName,
                style: GoogleFonts.inter(fontWeight: FontWeight.bold),
              ),
              accountEmail: Text(_isAdmin ? 'Administrator' : 'Warga Bank Sampah'),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Beranda'),
              onTap: () => Navigator.pop(context),
            ),
            if (_isAdmin)
              ListTile(
                leading: const Icon(Icons.admin_panel_settings_outlined, color: Color(0xFF3DA9FC)),
                title: const Text('Admin Panel', style: TextStyle(color: Color(0xFF3DA9FC), fontWeight: FontWeight.bold)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminDashboardPage()));
                },
              ),
            ListTile(
              leading: const Icon(Icons.account_balance_wallet_outlined),
              title: const Text('Cek Saldo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const CekStatusPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.history_outlined),
              title: const Text('Riwayat Saya'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Tentang Kami'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutPage()));
              },
            ),
            const Spacer(),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout_rounded, color: Color(0xFFEF4565)),
              title: const Text('Keluar Akun', style: TextStyle(color: Color(0xFFEF4565))),
              onTap: _handleLogout,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _fetchData,
        displacement: 80,
        color: const Color(0xFF3DA9FC),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // Custom App Bar / Header
            SliverAppBar(
              expandedHeight: 180.0,
              floating: false,
              pinned: true,
              backgroundColor: const Color(0xFF094067),
              actions: [
                IconButton(
                  onPressed: _handleLogout,
                  icon: const Icon(Icons.logout_rounded, color: Colors.white),
                ),
                const SizedBox(width: 8),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF3DA9FC), Color(0xFF094067)],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20, bottom: 30, right: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Halo, $_userName!',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Mari kelola sampah dengan bijak',
                          style: GoogleFonts.inter(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            
            // Interaction Cards - Updated Stats to match Laravel
            SliverToBoxAdapter(
              child: Transform.translate(
                offset: const Offset(0, -20),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          _buildStatCard(
                            'Total Setoran',
                            '2.480 kg',
                            Icons.balance_rounded,
                            const Color(0xFF3DA9FC),
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            'Saldo Warga',
                            '4.8 Jt',
                            Icons.payments_rounded,
                            const Color(0xFF34C759),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildStatCard(
                            'Didaur Ulang',
                            '1.240 kg',
                            Icons.recycling_rounded,
                            const Color(0xFFF2C14E),
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            'Penarikan',
                            '89 Kali',
                            Icons.outbox_rounded,
                            const Color(0xFFEF4565),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Guide Section (from Laravel - exactly same text)
            SliverPadding(
              padding: const EdgeInsets.only(top: 10, bottom: 24),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        '3 Langkah Mudah',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF094067),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 180,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        children: [
                          _buildStepCard(
                            '1',
                            '🗑️',
                            'Pilah & Setor Sampah',
                            'Pilah sampah sesuai jenisnya (Plastik, Kertas, Logam, dll), lalu isi form setoran online. Kode tiket otomatis dihasilkan sebagai bukti setoran.',
                          ),
                          _buildStepCard(
                            '2',
                            '💰',
                            'Dapatkan Saldo Tabungan',
                            'Petugas menimbang dan memverifikasi setoran. Saldo tabungan ditambahkan ke rekening Anda berdasarkan berat dan jenis sampah yang disetor.',
                          ),
                          _buildStepCard(
                            '3',
                            '📊',
                            'Pantau Riwayat & Penarikan',
                            'Cek status setoran dan riwayat tabungan kapan saja melalui halaman Cek Saldo. Saldo dapat ditarik sesuai jadwal operasional bank sampah.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Section Header
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Riwayat Terakhir',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF094067),
                      ),
                    ),
                    Icon(Icons.sort_rounded, color: const Color(0xFF90B4CE), size: 20),
                  ],
                ),
              ),
            ),

            // List or Loading
            _isLoading
                ? const SliverFillRemaining(
                    child: Center(
                      child: CircularProgressIndicator(color: Color(0xFF3DA9FC)),
                    ),
                  )
                : _riwayat.isEmpty
                    ? SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[300]),
                              const SizedBox(height: 16),
                              Text(
                                'Belum ada riwayat setoran',
                                style: GoogleFonts.inter(color: Colors.grey[500]),
                              ),
                            ],
                          ),
                        ),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final item = _riwayat[index];
                            
                            // Safe Date Parsing
                            String formattedDate = "-";
                            try {
                              if (item['created_at'] != null) {
                                final date = DateTime.parse(item['created_at']);
                                formattedDate = DateFormat('dd MMM yyyy • HH:mm').format(date);
                              }
                            } catch (e) {
                              formattedDate = "Format tanggal salah";
                            }

                            return Container(
                              margin: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF094067).withValues(alpha: 0.05),
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: InkWell(
                                  onTap: () => _showDetailSetoran(item),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF3DA9FC).withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: const Icon(
                                            Icons.recycling_rounded,
                                            color: Color(0xFF3DA9FC),
                                            size: 28,
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item['kode_tiket'] ?? 'N/A',
                                                style: GoogleFonts.inter(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                  color: const Color(0xFF094067),
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                '${item['jenis_sampah'] ?? 'Tanpa jenis'} • ${item['berat'] ?? '0'} kg',
                                                style: GoogleFonts.inter(
                                                  color: const Color(0xFF5F6C7B),
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              Text(
                                                formattedDate,
                                                style: GoogleFonts.inter(
                                                  color: const Color(0xFF90B4CE),
                                                  fontSize: 11,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        _buildStatusBadge(item['status'] ?? 'N/A'),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                          childCount: _riwayat.length,
                        ),
                      ),
            const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SetorPage()),
          );
          if (result == true) {
            _fetchData();
          }
        },
        backgroundColor: const Color(0xFF3DA9FC),
        elevation: 4,
        highlightElevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: const Icon(Icons.add_shopping_cart_rounded, color: Colors.white),
        label: Text(
          'SETOR SAMPAH',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }

  void _showDetailSetoran(dynamic item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF3DA9FC).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.receipt_long_rounded, color: Color(0xFF3DA9FC), size: 32),
            ),
            const SizedBox(height: 16),
            Text(
              'Detail Setoran',
              style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDetailRow('Kode Tiket', item['kode_tiket']),
            _buildDetailRow('Nama Nasabah', item['nama']),
            _buildDetailRow('Jenis Sampah', item['jenis_sampah']),
            _buildDetailRow('Berat', '${item['berat']} kg'),
            _buildDetailRow('Keterangan', item['keterangan'] ?? '-'),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Status Saat Ini:', style: TextStyle(fontWeight: FontWeight.w500)),
                _buildStatusBadge(item['status']),
              ],
            ),
          ],
        ),
      actions: [
          if (_isAdmin) ...[
            SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _updateStatusDialog(item),
                      icon: const Icon(Icons.edit_rounded, size: 18),
                      label: const Text('STATUS'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF34C759),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _handleDelete(item['id']),
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      label: const Text('HAPUS'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF4565),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF094067),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('TUTUP'),
            ),
          ),
        ],
      ),
    );
  }

  void _updateStatusDialog(dynamic item) {
    String selectedStatus = item['status'];
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          title: const Text('Ubah Status Setoran'),
          content: DropdownButtonFormField<String>(
            initialValue: selectedStatus,
            items: ['Menunggu', 'Diproses', 'Selesai', 'Ditolak']
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
            onChanged: (val) => setModalState(() => selectedStatus = val!),
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('BATAL')),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context); // Tutup dialog dropdown
                Navigator.pop(context); // Tutup dialog detail
                _handleUpdateStatus(item['id'], selectedStatus);
              },
              child: const Text('SIMPAN'),
            ),
          ],
        ),
      ),
    );
  }

  void _handleUpdateStatus(int id, String status) async {
    setState(() => _isLoading = true);
    final result = await ApiService.updateStatus(id, status);
    if (result['success']) {
      _fetchData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Status berhasil diperbarui')),
        );
      }
    } else {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? 'Gagal memperbarui status')),
        );
      }
    }
  }

  void _handleDelete(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: const Text('Apakah Anda yakin ingin menghapus data setoran ini?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('BATAL')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEF4565), foregroundColor: Colors.white),
            child: const Text('HAPUS'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      if (!mounted) return;
      Navigator.pop(context); // Tutup dialog detail
      setState(() => _isLoading = true);
      final result = await ApiService.deleteSetoran(id);
      if (mounted) {
        if (result['success']) {
          _fetchData();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Data berhasil dihapus')),
          );
        } else {
          setState(() => _isLoading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(result['message'] ?? 'Gagal menghapus data')),
          );
        }
      }
    }
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13, color: const Color(0xFF094067)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard(String num, String icon, String title, String desc) {
    return Container(
      width: 240,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF094067).withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(icon, style: const TextStyle(fontSize: 24)),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(color: Color(0xFF3DA9FC), shape: BoxShape.circle),
                child: Text(num, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 13, color: const Color(0xFF094067))),
          const SizedBox(height: 4),
          Text(desc, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF5F6C7B), height: 1.3)),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF094067).withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF094067),
              ),
            ),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF90B4CE),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    switch (status.toLowerCase()) {
      case 'selesai':
        color = const Color(0xFF34C759);
        break;
      case 'diproses':
        color = const Color(0xFF3DA9FC);
        break;
      case 'ditolak':
        color = const Color(0xFFEF4565);
        break;
      default:
        color = const Color(0xFFF2C14E);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        status.toUpperCase(),
        style: GoogleFonts.inter(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }
}

