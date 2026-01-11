import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../penyedia/menu_provider.dart';
import '../penyedia/favorite_penyedia.dart';
import '../model/makanan.dart';
import 'tambah_tampilan.dart';
import 'edit_tampilan.dart';
import 'detail_tampilan.dart';
import 'menu_tampilan.dart';
import 'favorite_tampilan.dart';
import 'login_tampilan.dart';

class BerandaLayar extends ConsumerStatefulWidget {
  final String? pesanSapaan; // Menerima pesan dari Login

  const BerandaLayar({super.key, this.pesanSapaan});

  @override
  ConsumerState<BerandaLayar> createState() => _BerandaLayarState();
}

class _BerandaLayarState extends ConsumerState<BerandaLayar> {
  final PageController _controller = PageController(viewportFraction: 0.88);
  int halamanAktif = 0;
  int indexNav = 0;
  late Timer timerAuto;

  // Variabel untuk mengontrol Popup
  bool _munculkanNotif = false;

  @override
  void initState() {
    super.initState();

    // 1. LOGIKA POPUP SAPAAN
    if (widget.pesanSapaan != null) {
      // Tunggu sebentar agar animasi masuk selesai, baru munculkan notif
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() => _munculkanNotif = true);

          // Hilangkan otomatis setelah 3 detik
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted) setState(() => _munculkanNotif = false);
          });
        }
      });
    }

    // 2. LOGIKA AUTO SLIDE CAROUSEL
    timerAuto = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_controller.hasClients) {
        final asyncData = ref.read(daftarMakananProvider);
        if (asyncData.hasValue) {
          final semuaMakanan = asyncData.value!;
          final menuUtama = semuaMakanan.where((m) => m.tipe == 'utama').toList();

          if (menuUtama.isNotEmpty) {
            int nextPage = halamanAktif + 1;
            if (nextPage >= menuUtama.length) nextPage = 0;
            _controller.animateToPage(nextPage, duration: const Duration(milliseconds: 800), curve: Curves.easeInOut);
          }
        }
      }
    });
  }

  @override
  void dispose() {
    timerAuto.cancel();
    _controller.dispose();
    super.dispose();
  }

  void keTabMenu() => setState(() => indexNav = 1);

  Widget judulSection(String teks, VoidCallback onLihatSemua) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(teks, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          GestureDetector(
            onTap: onLihatSemua,
            child: const Text("Lihat Semua", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final asyncData = ref.watch(daftarMakananProvider);
    final favoritIds = ref.watch(favoritProvider);
    const Color fixedGreen = Color(0xFF9A0303);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text("YopiFOOD"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginTampilan())),
          ),
        ],
      ),

      body: Stack(
        children: [
          // 1. KONTEN(Beranda / Menu / Favorit)
          indexNav == 0
              ? RefreshIndicator(
            onRefresh: () async => ref.refresh(daftarMakananProvider),
            child: asyncData.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(child: Text("Error: $err")),
              data: (semuaMakanan) {
                final menuUtama = semuaMakanan.where((m) => m.tipe == 'utama').toList();
                final populer = semuaMakanan.where((m) => m.tipe == 'populer').toList();
                final rekomendasi = semuaMakanan.where((m) => m.tipe == 'rekomendasi').toList();
                final topRated = semuaMakanan.where((m) => m.tipe == 'top_rated').toList();
                final menuLainnya = semuaMakanan.where((m) =>
                m.tipe != 'utama' && m.tipe != 'populer' && m.tipe != 'rekomendasi' && m.tipe != 'top_rated'
                ).toList();

                return _buildHome(favoritIds, fixedGreen, menuUtama, populer, rekomendasi, topRated, menuLainnya);
              },
            ),
          )
              : (indexNav == 1 ? const MenuTampilan() : const FavoriteTampilan()),

          AnimatedPositioned(
            duration: const Duration(milliseconds: 500), // Kecepatan animasi
            curve: Curves.easeOutBack, // Efek membal sedikit
            // Jika _munculkanNotif TRUE, dia turun ke posisi 20px dari atas.
            // Jika FALSE, dia sembunyi ke atas (-150px).
            top: _munculkanNotif ? 20 : -150,
            left: 20,
            right: 20,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(15),
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.green, // Warna Hijau Sukses
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
                      child: const Icon(Icons.sentiment_satisfied_alt, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Halo!", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                          const SizedBox(height: 4),
                          Text(widget.pesanSapaan ?? "Selamat Datang!", style: const TextStyle(fontSize: 14, color: Colors.white), maxLines: 2),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: fixedGreen,
        currentIndex: indexNav,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        onTap: (i) => setState(() => indexNav = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Menu"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorit"),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: fixedGreen,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TambahTampilan())),
      ),
    );
  }

  Widget _buildHome(Set<String> favorit, Color themeColor, List<Makanan> listUtama, List<Makanan> listPopuler, List<Makanan> listRekomendasi, List<Makanan> listTopRated, List<Makanan> listLainnya) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (listUtama.isNotEmpty)
            SizedBox(
              height: 260,
              child: PageView.builder(
                controller: _controller,
                itemCount: listUtama.length,
                onPageChanged: (i) => setState(() => halamanAktif = i),
                itemBuilder: (context, i) {
                  final item = listUtama[i];
                  return _buildCarouselItem(context, item, favorit.contains(item.id), themeColor);
                },
              ),
            ),

          if (listUtama.isNotEmpty)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(listUtama.length, (i) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == halamanAktif ? 16 : 8, height: 8,
                  decoration: BoxDecoration(color: i == halamanAktif ? themeColor : Colors.grey, borderRadius: BorderRadius.circular(6)),
                );
              }),
            ),

          if (listPopuler.isNotEmpty) ...[judulSection("Populer", keTabMenu), _buildHorizontalList(listPopuler, favorit, themeColor)],
          if (listRekomendasi.isNotEmpty) ...[judulSection("Rekomendasi", keTabMenu), _buildHorizontalList(listRekomendasi, favorit, themeColor)],
          if (listTopRated.isNotEmpty) ...[judulSection("Rating Teratas", keTabMenu), _buildHorizontalList(listTopRated, favorit, themeColor)],

          if (listLainnya.isNotEmpty) ...[
            const Padding(padding: EdgeInsets.fromLTRB(16, 20, 16, 8), child: Text("Menu Lainnya / Terbaru", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red))),
            ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: listLainnya.length,
              itemBuilder: (context, i) {
                final item = listLainnya[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(8),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailTampilan(makanan: item))),
                    onLongPress: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditTampilan(makananLama: item))),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(
                        width: 60, height: 60,
                        child: item.gambar.startsWith('http')
                            ? Image.network(item.gambar, fit: BoxFit.cover, errorBuilder: (c,e,s)=>const Icon(Icons.broken_image))
                            : Image.asset(item.gambar, fit: BoxFit.cover, errorBuilder: (c,e,s)=>const Icon(Icons.broken_image)),
                      ),
                    ),
                    title: Text(item.judul, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item.harga), Text("Tipe: ${item.tipe}", style: const TextStyle(fontSize: 10, color: Colors.grey))]),
                  ),
                );
              },
            ),
          ],
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _buildCarouselItem(BuildContext context, Makanan item, bool isFav, Color color) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailTampilan(makanan: item))),
      onLongPress: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditTampilan(makananLama: item))),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                image: DecorationImage(image: item.gambar.startsWith('http') ? NetworkImage(item.gambar) : AssetImage(item.gambar) as ImageProvider, fit: BoxFit.cover),
              ),
            ),
            Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), color: Colors.black26)),
            Positioned(left: 16, bottom: 16, child: Text(item.judul, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)))
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalList(List<Makanan> list, Set<String> fav, Color color) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16),
        itemCount: list.length,
        itemBuilder: (context, i) {
          final item = list[i];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailTampilan(makanan: item))),
            onLongPress: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditTampilan(makananLama: item))),
            child: Container(
              width: 130, margin: const EdgeInsets.only(right: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: SizedBox(
                      width: 130, height: 95,
                      child: Stack(
                        children: [
                          SizedBox.expand(child: item.gambar.startsWith('http') ? Image.network(item.gambar, fit: BoxFit.cover) : Image.asset(item.gambar, fit: BoxFit.cover)),
                          Positioned(
                            top: 6, right: 6,
                            child: GestureDetector(
                              onTap: () => ref.read(favoritProvider.notifier).toggle(item.id),
                              child: Icon(fav.contains(item.id) ? Icons.favorite : Icons.favorite_border, color: fav.contains(item.id) ? color : Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(item.judul, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(item.harga, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}