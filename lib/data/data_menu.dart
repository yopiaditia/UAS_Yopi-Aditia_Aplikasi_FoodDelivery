import '../model/makanan.dart';

/// MENU UTAMA (CAROUSEL)
const List<Makanan> menuUtama = [
  Makanan(
    id: 'u1',
    judul: 'Ayam Geprek Jumbo',
    kategori: 'Pedas / Nasi',
    harga: 'Rp25.000',
    gambar: 'assets/images/jumbo.jpg',
    deskripsi: 'Ayam geprek pedas dengan sambal super nikmat.',
    tipe: 'utama', // TAMBAHAN BARU
  ),
  Makanan(
    id: 'u2',
    judul: 'Naruto Ramen',
    kategori: 'Ramen / Jepang',
    harga: 'Rp35.000',
    gambar: 'assets/images/naruto.jpg',
    deskripsi: 'Ramen kuah creamy dengan topping telur dan chashu.',
    tipe: 'utama', // TAMBAHAN BARU
  ),
  Makanan(
    id: 'u3',
    judul: 'Nasi padang',
    kategori: 'Makanan berat',
    harga: 'Rp18.000',
    gambar: 'assets/images/naspad.jpg',
    deskripsi: 'Nasi padang terenakn di bandung',
    tipe: 'utama', // TAMBAHAN BARU
  ),
];

/// POPULER
///
const List<Makanan> populer = [
  Makanan(
    id: 'p1',
    judul: 'Sate Madura',
    kategori: 'Grill',
    harga: 'Rp30.000',
    gambar: 'assets/images/satemadura.jpg',
    deskripsi: 'Sate bumbu kacang yang gurih dan nikmat.',
    tipe: 'populer', // TAMBAHAN BARU
  ),
  Makanan(
    id: 'p2',
    judul: 'Nasi Goreng Spesial',
    kategori: 'Nasi',
    harga: 'Rp22.000',
    gambar: 'assets/images/nasigoreng.jpg',
    deskripsi: 'Nasi goreng lezat dengan ayam dan telur spesial.',
    tipe: 'populer', // TAMBAHAN BARU
  ),
  Makanan(
    id: 'p3',
    judul: 'Mie Ayam Bakso',
    kategori: 'Mie',
    harga: 'Rp20.000',
    gambar: 'assets/images/mieayam.jpg',
    deskripsi: 'Mie ayam porsi jumbo dengan kuah gurih.',
    tipe: 'populer', // TAMBAHAN BARU
  ),
];

/// REKOMENDASI
///
const List<Makanan> rekomendasi = [
  Makanan(
    id: 'r1',
    judul: 'Sushi Mini',
    kategori: 'Jepang',
    harga: 'Rp40.000',
    gambar: 'assets/images/sushi.jpg',
    deskripsi: 'Sushi roll segar isi salmon & timun (6 pcs).',
    tipe: 'rekomendasi', // TAMBAHAN BARU
  ),
  Makanan(
    id: 'r2',
    judul: 'Katsu Kari Jepang',
    kategori: 'Katsu',
    harga: 'Rp45.000',
    gambar: 'assets/images/katsu.jpg',
    deskripsi: 'Katsu daging renyah dengan kuah kari khas Jepang.',
    tipe: 'rekomendasi', // TAMBAHAN BARU
  ),
  Makanan(
    id: 'r3',
    judul: 'Lontong Kari',
    kategori: 'Makanan',
    harga: 'Rp18.000',
    gambar: 'assets/images/lontong.jpg',
    deskripsi: 'Lontong enak dengan harga murah',
    tipe: 'rekomendasi', // TAMBAHAN BARU
  ),
];

/// TOP RATED
///
const List<Makanan> topRated = [
  Makanan(
    id: 't1',
    judul: 'Soto Ayam',
    kategori: 'Makanan',
    harga: 'Rp15.000',
    gambar: 'assets/images/soto.jpg',
    deskripsi: 'Soto dengan ayam Terenak dan tesedap',
    tipe: 'top_rated', // TAMBAHAN BARU
  ),
  Makanan(
    id: 't2',
    judul: 'Pancake Madu',
    kategori: 'Dessert',
    harga: 'Rp28.000',
    gambar: 'assets/images/pancake.jpg',
    deskripsi: 'Pancake fluffy dengan madu organik.',
    tipe: 'top_rated', // TAMBAHAN BARU
  ),
  Makanan(
    id: 't3',
    judul: 'Grilled Salmon',
    kategori: 'Seafood',
    harga: 'Rp60.000',
    gambar: 'assets/images/salmon.jpg',
    deskripsi: 'Salmon panggang dengan saus lemon butter.',
    tipe: 'top_rated', // TAMBAHAN BARU
  ),
];