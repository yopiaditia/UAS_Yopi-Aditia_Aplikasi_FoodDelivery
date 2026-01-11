import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritNotifier extends StateNotifier<Set<String>> {
  // Awalnya kosong (belum ada yang disukai)
  FavoritNotifier() : super({});

  // Fungsi: Kalau ada dihapus, Kalau belum ada ditambah
  void toggle(String id) {
    if (state.contains(id)) {
      // HAPUS DARI FAVORIT
      state = {...state}..remove(id);
    } else {
      // MASUKKAN KE FAVORIT
      state = {...state}..add(id);
    }
  }
}

// Daftar Provider agar bisa dipanggil di mana saja
final favoritProvider = StateNotifierProvider<FavoritNotifier, Set<String>>((ref) {
  return FavoritNotifier();
});