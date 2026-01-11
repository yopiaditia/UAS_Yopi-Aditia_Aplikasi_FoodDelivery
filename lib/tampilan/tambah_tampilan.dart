import 'dart:io'; // Untuk File
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart'; // Plugin Galeri
import '../model/makanan.dart';
import '../penyedia/menu_provider.dart';

class TambahTampilan extends ConsumerStatefulWidget {
  const TambahTampilan({super.key});

  @override
  ConsumerState<TambahTampilan> createState() => _TambahTampilanState();
}

class _TambahTampilanState extends ConsumerState<TambahTampilan> {
  final _judulC = TextEditingController();
  final _hargaC = TextEditingController();
  final _kategoriC = TextEditingController();
  final _deskripsiC = TextEditingController();

  // Default pilihan awal 'utama'
  String _tipeDipilih = 'utama';

  bool _isLoading = false;

  // Variabel penampung foto yang dipilih
  File? _selectedImage;

  // FUNGSI BUKA GALERI
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    // Buka galeri HP
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path); // Simpan path foto
      });
    }
  }

  void simpanData() async {
    // Validasi: Judul & Gambar wajib ada
    if (_judulC.text.isEmpty || _selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Judul dan Foto wajib diisi!")),
      );
      return;
    }

    setState(() => _isLoading = true);

    final makananBaru = Makanan(
      id: '',
      judul: _judulC.text,
      harga: _hargaC.text,
      kategori: _kategoriC.text,
      deskripsi: _deskripsiC.text,
      gambar: '', // Nanti diurus oleh Provider
      tipe: _tipeDipilih,
    );

    // Panggil fungsi provider yang baru (kirim data + file foto)
    bool sukses = await tambahMakananBaru(makananBaru, _selectedImage!);

    setState(() => _isLoading = false);

    if (sukses) {
      ref.invalidate(daftarMakananProvider); // Refresh data agar beranda update
      if (mounted) {
        Navigator.pop(context); // Tutup halaman
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Berhasil Upload!")));
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Gagal upload data!")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Menu + Foto")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // --- AREA PILIH FOTO ---
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                // Jika sudah pilih foto, tampilkan fotonya. Jika belum, tampilkan ikon kamera.
                child: _selectedImage != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(_selectedImage!, fit: BoxFit.cover),
                )
                    : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
                    SizedBox(height: 8),
                    Text("Tekan untuk pilih foto"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // INPUT FORM
            TextField(controller: _judulC, decoration: const InputDecoration(labelText: "Nama Makanan", border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: _hargaC, decoration: const InputDecoration(labelText: "Harga (Contoh: Rp.25.000)", border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: _kategoriC, decoration: const InputDecoration(labelText: "Kategori (Contoh: Makanan/Minuman)", border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: _deskripsiC, decoration: const InputDecoration(labelText: "Deskripsi", border: OutlineInputBorder()), maxLines: 3),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _tipeDipilih,
              decoration: const InputDecoration(labelText: "Tipe Menu / Posisi", border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(value: 'utama', child: Text("Menu Utama (Carousel Besar)")),
                DropdownMenuItem(value: 'populer', child: Text("Kategori: Populer")),
                DropdownMenuItem(value: 'rekomendasi', child: Text("Kategori: Rekomendasi")),
                DropdownMenuItem(value: 'top_rated', child: Text("Kategori: Top Rated")),

                // === TAMBAHAN BARU ===
                DropdownMenuItem(value: 'lainnya', child: Text("Menu Standar (List Bawah)")),
                // =====================
              ],
              onChanged: (val) => setState(() => _tipeDipilih = val!),
            ),
            const SizedBox(height: 30),

            // TOMBOL SIMPAN
            SizedBox(
              width: double.infinity, height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFB22222)),
                onPressed: _isLoading ? null : simpanData,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("UPLOAD & SIMPAN", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }
}