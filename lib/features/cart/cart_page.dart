import 'package:flutter/material.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../state/cart_controller.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          final lines = cart.lines;
          if (lines.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_cart_outlined,
                      size: 64, color: AppColors.muted),
                  SizedBox(height: 12),
                  Text('Keranjang masih kosong',
                      style: TextStyle(color: AppColors.muted)),
                ],
              ),
            );
          }
          final bySeller = <String, List<CartLine>>{};
          for (final l in lines) {
            bySeller.putIfAbsent(l.product.seller, () => []).add(l);
          }
          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    for (final e in bySeller.entries) _sellerCard(e.key, e.value),
                  ],
                ),
              ),
              _summary(context),
            ],
          );
        },
      ),
    );
  }

  Widget _sellerCard(String seller, List<CartLine> lines) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Icon(Icons.storefront, size: 18, color: AppColors.green),
              const SizedBox(width: 6),
              Text(seller,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
            ]),
            const Divider(height: 20),
            for (final l in lines) _lineRow(l),
          ],
        ),
      );

  Widget _lineRow(CartLine l) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: l.product.category.color.withAlpha(36),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(l.product.category.icon,
                  color: l.product.category.color),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text('${rupiah(l.product.price)}/${l.product.unit}',
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.green)),
                ],
              ),
            ),
            IconButton(
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () => cart.decrease(l.product),
            ),
            Text('${l.qty}',
                style: const TextStyle(fontWeight: FontWeight.w700)),
            IconButton(
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () => cart.add(l.product),
            ),
          ],
        ),
      );

  Widget _summary(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Subtotal produk'),
                  Text(rupiah(cart.subtotal),
                      style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppColors.green)),
                ],
              ),
              const SizedBox(height: 4),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Ongkos kirim dan komisi platform dihitung di backend saat checkout (Tahap 4).',
                  style: TextStyle(fontSize: 11, color: AppColors.muted),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text(
                          'Checkout dan pembayaran belum tersambung. Tersedia di Tahap 4-6.')),
                ),
                child: const Text('Checkout (belum aktif)'),
              ),
            ],
          ),
        ),
      );
}
