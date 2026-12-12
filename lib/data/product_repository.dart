import 'models.dart';

/// Kontrak sumber data produk.
/// Tahap 3: buat SupabaseProductRepository yang mengimplementasikan kelas ini,
/// lalu ganti isi variabel [productRepository] di bawah.
abstract class ProductRepository {
  Future<List<Product>> getProducts();
}

/// DATA CONTOH SEMENTARA. Harga & nama toko adalah fiktif, bukan data pasar.
class SampleProductRepository implements ProductRepository {
  @override
  Future<List<Product>> getProducts() async => _sample;
}

final ProductRepository productRepository = SampleProductRepository();

const _sample = <Product>[
  Product(id: 'p1', name: 'Cabai Rawit Segar', price: 45000, unit: 'kg', seller: 'Tani Makmur', location: 'Garut, Jawa Barat', categoryIndex: 0, rating: 4.8, sold: 320, distanceKm: 12, isFeatured: true),
  Product(id: 'p2', name: 'Tomat Merah Organik', price: 18000, unit: 'kg', seller: 'Kebun Lembang', location: 'Bandung Barat', categoryIndex: 0, rating: 4.7, sold: 210, distanceKm: 25, isNew: true),
  Product(id: 'p3', name: 'Mangga Harum Manis', price: 32000, unit: 'kg', seller: 'Sari Buah', location: 'Probolinggo, Jawa Timur', categoryIndex: 1, rating: 4.6, sold: 180, distanceKm: 140, isFeatured: true),
  Product(id: 'p4', name: 'Beras Pandan Wangi', price: 15500, unit: 'kg', seller: 'Gapoktan Cianjur', location: 'Cianjur, Jawa Barat', categoryIndex: 2, rating: 4.9, sold: 950, distanceKm: 60, isFeatured: true),
  Product(id: 'p5', name: 'Kopi Arabika Gayo', price: 120000, unit: '500 g', seller: 'Koperasi Gayo', location: 'Aceh Tengah', categoryIndex: 3, rating: 4.9, sold: 410, distanceKm: 2100, isNew: true, isFeatured: true),
  Product(id: 'p6', name: 'Jahe Merah Kering', price: 55000, unit: 'kg', seller: 'Rempah Nusa', location: 'Temanggung, Jawa Tengah', categoryIndex: 4, rating: 4.5, sold: 130, distanceKm: 90),
  Product(id: 'p7', name: 'Kambing Etawa Jantan', price: 2800000, unit: 'ekor', seller: 'Ternak Barokah', location: 'Purworejo, Jawa Tengah', categoryIndex: 5, rating: 4.7, sold: 22, distanceKm: 75),
  Product(id: 'p8', name: 'Telur Ayam Kampung', price: 38000, unit: '10 butir', seller: 'Ayam Desa', location: 'Sleman, DIY', categoryIndex: 6, rating: 4.6, sold: 540, distanceKm: 8, isNew: true),
  Product(id: 'p9', name: 'Ikan Nila Segar', price: 32000, unit: 'kg', seller: 'Mina Jaya', location: 'Purwakarta, Jawa Barat', categoryIndex: 7, rating: 4.4, sold: 260, distanceKm: 40, isNew: true),
  Product(id: 'p10', name: 'Keripik Singkong Pedas', price: 22000, unit: 'pak', seller: 'UMKM Rasa Desa', location: 'Malang, Jawa Timur', categoryIndex: 8, rating: 4.8, sold: 700, distanceKm: 95, isFeatured: true),
  Product(id: 'p11', name: 'Bibit Cabai Unggul', price: 12000, unit: 'pak', seller: 'Tani Bibit', location: 'Lembang, Jawa Barat', categoryIndex: 9, rating: 4.5, sold: 150, distanceKm: 28),
  Product(id: 'p12', name: 'Pupuk Kompos Organik', price: 25000, unit: '5 kg', seller: 'Hijau Lestari', location: 'Bogor, Jawa Barat', categoryIndex: 9, rating: 4.6, sold: 330, distanceKm: 55, isNew: true),
];
