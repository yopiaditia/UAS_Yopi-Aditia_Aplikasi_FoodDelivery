import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/makanan.dart';

class FavoritNotifier extends StateNotifier<List<Makanan>> {
  FavoritNotifier() : super([]);

  void toggle(Makanan item) {
    final copy = [...state];

    if (copy.any((m) => m.id == item.id)) {
      copy.removeWhere((m) => m.id == item.id);
    } else {
      copy.add(item);
    }

    state = copy;
  }

  bool isFavorite(String id) {
    return state.any((m) => m.id == id);
  }
}

final favoritProvider =
StateNotifierProvider<FavoritNotifier, List<Makanan>>((ref) {
  return FavoritNotifier();
});
