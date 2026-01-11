import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../model/makanan.dart';
import '../penyedia/menu_provider.dart';

class EditTampilan extends ConsumerStatefulWidget {
  final Makanan makananLama;
  const EditTampilan({super.key, required this.makananLama});

  @override
  ConsumerState<EditTampilan> createState() => _EditTampilanState();
}

class _EditTampilanState extends ConsumerState<EditTampilan> {
  late TextEditingController _judulC;
  late TextEditingController _hargaC;
  late TextEditingController _kategoriC;
  late TextEditingController _deskripsiC;
  String _tipeDipilih = 'lainnya';
  File? _newImage;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final m = widget.makananLama;
    _judulC = TextEditingController(text: m.judul);
    _hargaC = TextEditingController(text: m.harga);
    _kategoriC = TextEditingController(text: m.kategori);
    _deskripsiC = TextEditingController(text: m.deskripsi);

    const listTipe = ['utama', 'populer', 'rekomendasi', 'top_rated', 'lainnya'];
    if (listTipe.contains(m.tipe)) {
      _tipeDipilih = m.tipe;
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) setState(() => _newImage = File(pickedFile.path));
  }

  // --- FUNGSI UPDATE ---
  void updateData() async {
    setState(() => _isLoading = true);
    final makananUpdate = Makanan(
      id: widget.makananLama.id,
      judul: _judulC.text,
      harga: _hargaC.text,
      kategori: _kategoriC.text,
      deskripsi: _deskripsiC.text,
      gambar: '',
      tipe: _tipeDipilih,
    );
    bool sukses = await updateMakanan(makananUpdate, _newImage);
    setState(() => _isLoading = false);

    if (sukses) {
      ref.invalidate(daftarMakananProvider);
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Berhasil Update!")));
      }
    }
  }

  // --- FUNGSI HAPUS (BARU) ---
  void konfirmasiHapus() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Menu?"),
        content: const Text("Data yang dihapus tidak bisa dikembalikan."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx), // Batal
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx); // Tutup Dialog
              prosesHapus(); // Lanjut Hapus
            },
            child: const Text("HAPUS", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void prosesHapus() async {
    setState(() => _isLoading = true);

    // Panggil Provider Hapus
    bool sukses = await hapusMakanan(widget.makananLama.id);

    setState(() => _isLoading = false);

    if (sukses) {
      ref.invalidate(daftarMakananProvider); // Refresh Beranda
      if (mounted) {
        Navigator.pop(context); // Keluar dari halaman Edit
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Menu Berhasil Dihapus")));
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Gagal Menghapus Data")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Menu")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 180, width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200], borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: _newImage != null
                      ? Image.file(_newImage!, fit: BoxFit.cover)
                      : Image.network(widget.makananLama.gambar, fit: BoxFit.cover, errorBuilder: (c,e,s)=>const Icon(Icons.broken_image)),
                ),
              ),
            ),
            const SizedBox(height: 20),

            TextField(controller: _judulC, decoration: const InputDecoration(labelText: "Nama", border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: _hargaC, decoration: const InputDecoration(labelText: "Harga", border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: _kategoriC, decoration: const InputDecoration(labelText: "Kategori", border: OutlineInputBorder())),
            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: _tipeDipilih,
              decoration: const InputDecoration(labelText: "Tipe Menu", border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(value: 'utama', child: Text("Menu Utama")),
                DropdownMenuItem(value: 'populer', child: Text("Populer")),
                DropdownMenuItem(value: 'rekomendasi', child: Text("Rekomendasi")),
                DropdownMenuItem(value: 'top_rated', child: Text("Top Rated")),
                DropdownMenuItem(value: 'lainnya', child: Text("Lainnya (Bawah)")),
              ],
              onChanged: (val) => setState(() => _tipeDipilih = val!),
            ),
            const SizedBox(height: 30),

            // TOMBOL SIMPAN (BIRU)
            SizedBox(
              width: double.infinity, height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[800]),
                onPressed: _isLoading ? null : updateData,
                child: const Text("SIMPAN PERUBAHAN", style: TextStyle(color: Colors.white)),
              ),
            ),

            const SizedBox(height: 15),

            // --- TOMBOL HAPUS (MERAH) ---
            SizedBox(
              width: double.infinity, height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                ),
                onPressed: _isLoading ? null : konfirmasiHapus,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.red)
                    : const Text("HAPUS MENU INI", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}