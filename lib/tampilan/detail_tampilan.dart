import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/makanan.dart';
import '../penyedia/favorite_penyedia.dart';

class DetailTampilan extends ConsumerWidget {
  final Makanan makanan;

  const DetailTampilan({super.key, required this.makanan});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Cek apakah menu ini ada di daftar favorit
    final isFav = ref.watch(favoritProvider).contains(makanan.id);

    return Scaffold(
      backgroundColor: Colors.white,
      // AppBar Transparan agar gambar terlihat full ke atas
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), shape: BoxShape.circle),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. GAMBAR BESAR HEADER
            SizedBox(
              height: 300,
              width: double.infinity,
              child: Hero( // Animasi transisi halus
                tag: makanan.id,
                child: makanan.gambar.startsWith('http')
                    ? Image.network(makanan.gambar, fit: BoxFit.cover, errorBuilder: (c,e,s)=> Container(color: Colors.grey))
                    : Image.asset(makanan.gambar, fit: BoxFit.cover, errorBuilder: (c,e,s)=> Container(color: Colors.grey)),
              ),
            ),

            // 2. KONTEN RINCIAN
            Transform.translate(
              offset: const Offset(0, -30), // Tarik sedikit ke atas agar menumpuk gambar
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Garis kecil di tengah (Pemanis)
                    Center(child: Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)))),
                    const SizedBox(height: 20),

                    // Kategori & Rating (Dummy)
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(color: Colors.orange[100], borderRadius: BorderRadius.circular(5)),
                          child: Text(makanan.kategori.toUpperCase(), style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                        const Spacer(),
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const Text(" 4.8", style: TextStyle(fontWeight: FontWeight.bold)),
                        const Text(" (50+ Ulasan)", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 15),

                    // Judul & Harga
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            makanan.judul,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(
                          makanan.harga,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF9A0303)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Deskripsi
                    const Text("Deskripsi", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(
                      makanan.deskripsi,
                      style: const TextStyle(color: Colors.grey, height: 1.5, fontSize: 15),
                    ),

                    const SizedBox(height: 30),

                    // Info Tambahan (Tipe)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, color: Colors.blue),
                          const SizedBox(width: 10),
                          Text("Posisi Menu: ${makanan.tipe}"),
                        ],
                      ),
                    ),

                    const SizedBox(height: 80), // Ruang untuk tombol bawah
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // TOMBOL FAVORIT & BELI DI BAWAH
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: Row(
          children: [
            // Tombol Favorit (Border)
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? const Color(0xFF9A0303) : Colors.grey),
                onPressed: () {
                  ref.read(favoritProvider.notifier).toggle(makanan.id);
                },
              ),
            ),
            const SizedBox(width: 15),

            // Tombol Pesan Sekarang
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9A0303),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Fitur Pesan belum dibuat!")));
                },
                child: const Text("Pesan Sekarang", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}