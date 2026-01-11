import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../penyedia/menu_provider.dart';
import '../penyedia/favorite_penyedia.dart';
import '../model/makanan.dart';
import 'detail_tampilan.dart'; // IMPORT WAJIB
import 'edit_tampilan.dart';

class MenuTampilan extends ConsumerWidget {
  const MenuTampilan({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Ambil Data
    final asyncData = ref.watch(daftarMakananProvider);
    final listIdFavorit = ref.watch(favoritProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: asyncData.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Error: $err")),
        data: (semuaMakanan) {
          if (semuaMakanan.isEmpty) {
            return const Center(child: Text("Belum ada menu"));
          }

          // Tampilkan Grid 2 Kolom
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // 2 Kolom
              childAspectRatio: 0.75, // Perbandingan lebar:tinggi
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
            ),
            itemCount: semuaMakanan.length,
            itemBuilder: (context, i) {
              final item = semuaMakanan[i];
              final isFav = listIdFavorit.contains(item.id);

              return GestureDetector(
                // --- KLIK UNTUK DETAIL ---
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => DetailTampilan(makanan: item)));
                },
                // --- TEKAN LAMA UNTUK EDIT ---
                onLongPress: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => EditTampilan(makananLama: item)));
                },

                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(color: Colors.grey.shade200, blurRadius: 5, offset: const Offset(0, 3)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // GAMBAR
                      Expanded(
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                              child: SizedBox.expand(
                                child: item.gambar.startsWith('http')
                                    ? Image.network(item.gambar, fit: BoxFit.cover)
                                    : Image.asset(item.gambar, fit: BoxFit.cover),
                              ),
                            ),
                            // LOVE ICON
                            Positioned(
                              top: 8, right: 8,
                              child: GestureDetector(
                                onTap: () => ref.read(favoritProvider.notifier).toggle(item.id),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white,
                                  radius: 14,
                                  child: Icon(
                                    isFav ? Icons.favorite : Icons.favorite_border,
                                    color: isFav ? const Color(0xFF9A0303) : Colors.grey,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // TEKS
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.judul,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.harga,
                              style: const TextStyle(color: Color(0xFF9A0303), fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}