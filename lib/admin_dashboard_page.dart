import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'api_service.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  bool _isLoading = false;
  List<dynamic> _setoranList = [];

  @override
  void initState() {
    super.initState();
    _fetchSetoran();
  }

  Future<void> _fetchSetoran() async {
    setState(() => _isLoading = true);
    final result = await ApiService.getAllSetoran();
    setState(() {
      _isLoading = false;
      if (result['success']) {
        _setoranList = result['data'];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD8EEFE),
      appBar: AppBar(
        title: const Text('Admin Panel'),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _fetchSetoran,
            icon: const Icon(Icons.refresh, color: Color(0xFF3DA9FC)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3DA9FC).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.admin_panel_settings, color: Color(0xFF3DA9FC)),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Setoran Terbaru',
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF094067),
                      ),
                    ),
                    Text(
                      'Data setoran sampah warga yang sedang diproses.',
                      style: GoogleFonts.inter(color: const Color(0xFF5F6C7B), fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Table Card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF094067).withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: _isLoading 
                ? const Padding(
                    padding: EdgeInsets.all(100),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowColor: MaterialStateProperty.all(const Color(0xFFF8FAFC)),
                      columns: [
                        _buildColumn('Nama Warga'),
                        _buildColumn('Jenis'),
                        _buildColumn('Berat'),
                        _buildColumn('Status'),
                        _buildColumn('Aksi'),
                      ],
                      rows: _setoranList.map((item) => DataRow(
                        cells: [
                          DataCell(Text(item['nama'] ?? '-', style: const TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text(item['jenis_sampah'] ?? '-')),
                          DataCell(Text('${item['berat']} kg')),
                          DataCell(_buildStatusBadge(item['status'])),
                          DataCell(Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit_outlined, size: 18, color: Colors.orange),
                                onPressed: () => _showUpdateStatusDialog(item),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                                onPressed: () => _confirmDelete(item['id']),
                              ),
                            ],
                          )),
                        ],
                      )).toList(),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }

  DataColumn _buildColumn(String label) {
    return DataColumn(
      label: Text(
        label,
        style: GoogleFonts.inter(
          fontWeight: FontWeight.bold,
          color: const Color(0xFF094067),
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String? status) {
    Color color = Colors.grey;
    String label = status ?? 'Menunggu';
    
    switch (label) {
      case 'Selesai': color = const Color(0xFF34C759); break;
      case 'Diproses': color = const Color(0xFF3DA9FC); break;
      case 'Ditolak': color = const Color(0xFFEF4565); break;
      default: color = const Color(0xFF90B4CE);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showUpdateStatusDialog(dynamic item) {
    String currentStatus = item['status'] ?? 'Menunggu';
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Status Setoran'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['Menunggu', 'Diproses', 'Selesai', 'Ditolak'].map((s) => ListTile(
            title: Text(s),
            leading: Radio<String>(
              value: s,
              groupValue: currentStatus,
              onChanged: (val) {
                Navigator.pop(context);
                _updateStatus(item['id'], val!);
              },
            ),
          )).toList(),
        ),
      ),
    );
  }

  Future<void> _updateStatus(int id, String status) async {
    setState(() => _isLoading = true);
    final result = await ApiService.updateStatus(id, status);
    if (result['success']) {
      _fetchSetoran();
    } else {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _confirmDelete(int id) async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Data?'),
        content: const Text('Data setoran ini akan dihapus permanen.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() => _isLoading = true);
      final result = await ApiService.deleteSetoran(id);
      if (result['success']) {
        _fetchSetoran();
      } else {
        setState(() => _isLoading = false);
      }
    }
  }
}
