import 'dart:convert';
import 'dart:io'; // WAJIB ADA: Untuk menangani File
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/makanan.dart';

// Provider ambil data (GET)
final daftarMakananProvider = FutureProvider<List<Makanan>>((ref) async {
  final url = Uri.parse('http://10.0.2.2/myresto_api/get_makanan.php');

  try {
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List result = json.decode(response.body);
      return result.map((e) => Makanan.fromJson(e)).toList();
    } else {
      throw Exception('Server error: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Gagal koneksi: $e');
  }
});

// FUNGSI BARU: UPLOAD GAMBAR (POST)
Future<bool> tambahMakananBaru(Makanan makanan, File imageFile) async {

  // URL untuk upload
  final url = Uri.parse('http://10.0.2.2/myresto_api/add_makanan.php');

  try {
    // 1. Buat Request Multipart
    var request = http.MultipartRequest('POST', url);

    // 2. Isi Data Teks
    request.fields['judul'] = makanan.judul;
    request.fields['harga'] = makanan.harga;
    request.fields['kategori'] = makanan.kategori;
    request.fields['deskripsi'] = makanan.deskripsi;
    request.fields['tipe'] = makanan.tipe;

    // 3. Isi Data File Gambar
    var pic = await http.MultipartFile.fromPath('gambar', imageFile.path);
    request.files.add(pic);

    // 4. Kirim Paket
    var streamedResponse = await request.send();


    // Ubah respon stream menjadi respon biasa agar bisa dibaca teksnya
    var response = await http.Response.fromStream(streamedResponse);

    // LOGGING: Cetak jawaban server di Terminal Android Studio (Tab Run)
    print("------------------------------------------------");
    print("STATUS CODE: ${response.statusCode}");
    print("JAWABAN SERVER: ${response.body}"); // <--- INI AKAN KASIH TAHU ERRORNYA
    print("------------------------------------------------");

    if (response.statusCode == 200) {
      // Decode JSON dari PHP
      var data = json.decode(response.body);

      return data['sukses'] ?? false;
    } else {
      print("Gagal Koneksi. Status: ${response.statusCode}");
      return false;
    }

  } catch (e) {
    print("Error Aplikasi (Exception): $e");
    return false;
  }
}

// FUNGSI UPDATE / EDIT
Future<bool> updateMakanan(Makanan makanan, File? imageFile) async {
  final url = Uri.parse('http://10.0.2.2/myresto_api/update_makanan.php');

  try {
    var request = http.MultipartRequest('POST', url);

    // Kirim ID
    request.fields['id'] = makanan.id;

    // Kirim Data Teks Baru
    request.fields['judul'] = makanan.judul;
    request.fields['harga'] = makanan.harga;
    request.fields['kategori'] = makanan.kategori;
    request.fields['deskripsi'] = makanan.deskripsi;
    request.fields['tipe'] = makanan.tipe;

    // Kirim Gambar
    if (imageFile != null) {
      var pic = await http.MultipartFile.fromPath('gambar', imageFile.path);
      request.files.add(pic);
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    print("STATUS UPDATE: ${response.statusCode}");
    print("JAWABAN UPDATE: ${response.body}");

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      return data['sukses'] ?? false;
    } else {
      return false;
    }
  } catch (e) {
    print("Error Update: $e");
    return false;
  }
}

// FUNGSI HAPUS DATA
Future<bool> hapusMakanan(String id) async {
  final url = Uri.parse('http://10.0.2.2/myresto_api/delete_makanan.php');

  try {
    var response = await http.post(url, body: {'id': id});

    print("STATUS DELETE: ${response.statusCode}");
    print("JAWABAN DELETE: ${response.body}");

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      return data['sukses'] ?? false;
    } else {
      return false;
    }
  } catch (e) {
    print("Error Delete: $e");
    return false;
  }
}