import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../data/models.dart';
import '../../data/product_repository.dart';
import '../../widgets/agro_logo.dart';
import '../../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.onOpenMarket,
    required this.onOpenAi,
  });

  final VoidCallback onOpenMarket;
  final VoidCallback onOpenAi;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final Future<List<Product>> _future = productRepository.getProducts();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: FutureBuilder<List<Product>>(
        future: _future,
        builder: (context, snap) {
          final all = snap.data ?? const <Product>[];
          final featured = all.where((p) => p.isFeatured).toList();
          final nearest = [...all]
            ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
          final newest = all.where((p) => p.isNew).toList();
          final top = [...all]..sort((a, b) => b.rating.compareTo(a.rating));
          return ListView(
            padding: const EdgeInsets.only(top: 12, bottom: 24),
            children: [
              _header(),
              const SizedBox(height: 16),
              _searchBar(),
              const SizedBox(height: 16),
              _banner(),
              const SizedBox(height: 20),
              _categories(),
              if (snap.connectionState != ConnectionState.done)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else ...[
                _section('Produk Pilihan', featured),
                _section('Produk Terdekat', nearest.take(6).toList(),
                    note: 'Contoh jarak'),
                _section('Produk Terbaru', newest),
                _section('Rekomendasi AI', top.take(6).toList(),
                    note: 'Contoh, AI belum aktif'),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _header() => const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            AgroLogo(size: 46),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('AGRO NUSANTARA',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.green,
                        letterSpacing: 0.5)),
                Text('Dari Desa untuk Nusantara',
                    style: TextStyle(fontSize: 12, color: AppColors.muted)),
              ],
            ),
          ],
        ),
      );

  Widget _searchBar() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: widget.onOpenMarket,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: AppColors.muted),
                SizedBox(width: 10),
                Text('Cari sayur, beras, ikan, bibit...',
                    style: TextStyle(color: AppColors.muted)),
              ],
            ),
          ),
        ),
      );

  Widget _banner() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          height: 150,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [AppColors.green, AppColors.darkGreen],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              const Positioned(
                right: -4,
                bottom: -8,
                child: Icon(Icons.eco, size: 110, color: Color(0x33FFFFFF)),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text('Banner contoh',
                        style: TextStyle(
                            fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(height: 10),
                  const Text('Panen segar\nlangsung dari desa',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          height: 1.2,
                          fontWeight: FontWeight.w800)),
                ],
              ),
            ],
          ),
        ),
      );

  Widget _categories() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text('Kategori',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 96,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: kCategories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, i) {
                final c = kCategories[i];
                return InkWell(
                  onTap: widget.onOpenMarket,
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox(
                    width: 76,
                    child: Column(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: c.color.withAlpha(36),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(c.icon, color: c.color),
                        ),
                        const SizedBox(height: 6),
                        Text(c.name,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 11)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );

  Widget _section(String title, List<Product> items, {String? note}) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
          child: Row(
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700)),
              const Spacer(),
              if (note != null)
                Text(note,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.muted)),
            ],
          ),
        ),
        SizedBox(
          height: 252,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) =>
                SizedBox(width: 160, child: ProductCard(product: items[i])),
          ),
        ),
      ],
    );
  }
}
