import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ApiService {
  static final supabase = Supabase.instance.client;

  // REGISTER
  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    String confirmPassword,
  ) async {
    try {
      if (password != confirmPassword) {
        return {'success': false, 'message': 'Password tidak cocok'};
      }

      final response = await supabase.auth.signUp(
        email: email,
        password: password,
        data: {'name': name},
      );

      if (response.user != null) {
        return {
          'success': true,
          'message': 'Registrasi berhasil! Silakan cek email untuk konfirmasi (jika aktif).',
          'data': response.user,
        };
      }
      return {'success': false, 'message': 'Registrasi gagal'};
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  // LOGIN
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user', jsonEncode({
          'id': response.user!.id,
          'email': response.user!.email,
          'name': response.user!.userMetadata?['name'] ?? 'User',
          'role': response.user!.userMetadata?['role'] ?? 'user',
        }));
        
        return {
          'success': true,
          'user': response.user,
          'access_token': response.session?.accessToken,
        };
      }
      return {'success': false, 'message': 'Login gagal'};
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  // LOGOUT
  static Future<void> logout() async {
    await supabase.auth.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // GET USER DEPOSITS
  static Future<Map<String, dynamic>> getSetoran() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      final response = await supabase
          .from('setoran')
          .select()
          .eq('user_id', userId!)
          .order('created_at', ascending: false);

      return {'success': true, 'data': response};
    } catch (e) {
      return {'success': false, 'message': 'Gagal mengambil data: $e'};
    }
  }

  // CREATE DEPOSIT
  static Future<Map<String, dynamic>> createSetoran(Map<String, dynamic> data) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      final kodeTiket = 'TKT-${DateTime.now().millisecondsSinceEpoch}';
      
      final response = await supabase.from('setoran').insert({
        'nama': data['nama'],
        'jenis_sampah': data['jenis_sampah'],
        'berat': double.parse(data['berat'].toString()),
        'status': 'Menunggu',
        'user_id': userId,
        'kode_tiket': kodeTiket,
        'keterangan': data['keterangan'],
      }).select().single();

      return {'success': true, 'data': response};
    } catch (e) {
      return {'success': false, 'message': 'Gagal membuat setoran: $e'};
    }
  }

  // CHECK TICKET (Public)
  static Future<Map<String, dynamic>> checkTicket(String kodeTiket) async {
    try {
      final response = await supabase
          .from('setoran')
          .select()
          .eq('kode_tiket', kodeTiket)
          .single();

      return {'success': true, 'data': response};
    } catch (e) {
      return {'success': false, 'message': 'Tiket tidak ditemukan'};
    }
  }

  // ADMIN: GET ALL
  static Future<Map<String, dynamic>> getAllSetoran() async {
    try {
      final response = await supabase
          .from('setoran')
          .select()
          .order('created_at', ascending: false);

      return {'success': true, 'data': response};
    } catch (e) {
      return {'success': false, 'message': 'Gagal mengambil data admin: $e'};
    }
  }

  // ADMIN: UPDATE STATUS
  static Future<Map<String, dynamic>> updateStatus(int id, String status) async {
    try {
      await supabase
          .from('setoran')
          .update({'status': status})
          .eq('id', id);

      return {'success': true};
    } catch (e) {
      return {'success': false, 'message': 'Gagal update status: $e'};
    }
  }

  // ADMIN: DELETE
  static Future<Map<String, dynamic>> deleteSetoran(int id) async {
    try {
      await supabase.from('setoran').delete().eq('id', id);
      return {'success': true};
    } catch (e) {
      return {'success': false, 'message': 'Gagal menghapus: $e'};
    }
  }
}
