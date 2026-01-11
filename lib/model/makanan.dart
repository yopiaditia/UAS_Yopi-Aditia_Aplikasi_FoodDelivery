class Makanan {
  final String id;
  final String judul;
  final String kategori;
  final String harga;
  final String gambar;
  final String deskripsi;
  final String tipe;

  const Makanan({
    required this.id,
    required this.judul,
    required this.kategori,
    required this.harga,
    required this.gambar,
    required this.deskripsi,
    required this.tipe,
  });

  // Fungsi untuk mengubah data JSON dari PHP menjadi Object Makanan
  factory Makanan.fromJson(Map<String, dynamic> json) {
    return Makanan(
      id: json['id']?.toString() ?? '0',
      judul: json['judul'] ?? '',
      kategori: json['kategori'] ?? '',
      harga: json['harga'] ?? '',
      gambar: json['gambar'] ?? '',
      deskripsi: json['deskripsi'] ?? '',
      tipe: json['tipe'] ?? 'umum',
    );
  }
}