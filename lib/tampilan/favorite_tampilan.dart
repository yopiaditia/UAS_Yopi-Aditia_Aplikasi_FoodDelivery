import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/makanan.dart';
import '../penyedia/menu_provider.dart';
import '../penyedia/favorite_penyedia.dart';
import 'edit_tampilan.dart';
import 'detail_tampilan.dart';

class FavoriteTampilan extends ConsumerWidget {
  const FavoriteTampilan({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncData = ref.watch(daftarMakananProvider);
    final listIdFavorit = ref.watch(favoritProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9), // Sedikit abu-abu biar elegan
      body: asyncData.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Error: $err")),
        data: (semuaMakanan) {

          final makananFavorit = semuaMakanan
              .where((m) => listIdFavorit.contains(m.id))
              .toList();

          if (makananFavorit.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
                  const SizedBox(height: 10),
                  const Text("Belum ada menu favorit", style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: makananFavorit.length,
            itemBuilder: (context, i) {
              final item = makananFavorit[i];

              return Card(
                margin: const EdgeInsets.only(bottom: 15),
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),

                  // --- FITUR KLIK UNTUK LIHAT DETAIL ---
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DetailTampilan(makanan: item))
                    );
                  },
                  // -------------------------------------------

                  leading: Hero(
                    tag: item.id,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        width: 70, height: 70,
                        child: item.gambar.startsWith('http')
                            ? Image.network(item.gambar, fit: BoxFit.cover, errorBuilder: (c,e,s)=>const Icon(Icons.broken_image))
                            : Image.asset(item.gambar, fit: BoxFit.cover, errorBuilder: (c,e,s)=>const Icon(Icons.broken_image)),
                      ),
                    ),
                  ),

                  title: Text(item.judul, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  subtitle: Text(item.harga, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),

                  trailing: IconButton(
                    icon: const Icon(Icons.favorite, color: Color(0xFF9A0303), size: 30),
                    onPressed: () {
                      ref.read(favoritProvider.notifier).toggle(item.id);
                    },
                  ),

                  onLongPress: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => EditTampilan(makananLama: item)));
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}