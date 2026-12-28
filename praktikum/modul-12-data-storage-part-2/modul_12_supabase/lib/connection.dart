import 'package:supabase_flutter/supabase_flutter.dart';

// Koneksi Supabase
Future<void> Connection() async {
  await Supabase.initialize(
    url: 'https://bzbjlinbpwqnmuvbdzso.supabase.co',
    anonKey: 'sb_publishable_6EOJFA1NSaBBr4exi7E4_Q_1rRgvPv1',
  );
}

// Inisialisasi database
final db = Supabase.instance.client;
String table = 'karyawan';

// CREATE
Future<void> insertData(Map<String, dynamic> row) async {
  try {
    await db.from(table).insert(row);
    print('Data berhasil dikirim');
  } catch (e) {
    print('Gagal menambahkan data: $e');
    rethrow;
  }
}

// READ
Future<List<Map<String, dynamic>>> getData() async {
  try {
    final response = await db.from(table).select();
    return List<Map<String, dynamic>>.from(response);
  } catch (e) {
    print('Gagal mengambil data: $e');
    rethrow;
  }
}

// UPDATE
Future<void> updateData(Map<String, dynamic> row) async {
  try {
    await db.from(table).update({
      'nama': row['nama'],
      'gaji': row['gaji'],
    }).eq('id', row['id']);

    print('Data berhasil diperbarui');
  } catch (e) {
    print('Gagal memperbarui data: $e');
    rethrow;
  }
}

// DELETE
Future<void> deleteData(String id) async {
  try {
    await db.from(table).delete().eq('id', id);
    print('Data berhasil dihapus');
  } catch (e) {
    print('Gagal menghapus data: $e');
    rethrow;
  }
}
