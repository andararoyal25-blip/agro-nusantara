import 'package:flutter/foundation.dart';

import '../data/models.dart';

class CartLine {
  CartLine(this.product, this.qty);
  final Product product;
  int qty;
}

/// Keranjang sementara (di memori). Tahap 4: sinkronkan ke Supabase.
class CartController extends ChangeNotifier {
  final Map<String, CartLine> _lines = {};

  List<CartLine> get lines => _lines.values.toList();
  int get count => _lines.values.fold(0, (s, l) => s + l.qty);
  int get subtotal =>
      _lines.values.fold(0, (s, l) => s + l.product.price * l.qty);

  void add(Product p) {
    final line = _lines[p.id];
    if (line == null) {
      _lines[p.id] = CartLine(p, 1);
    } else {
      line.qty++;
    }
    notifyListeners();
  }

  void decrease(Product p) {
    final line = _lines[p.id];
    if (line == null) return;
    if (line.qty <= 1) {
      _lines.remove(p.id);
    } else {
      line.qty--;
    }
    notifyListeners();
  }

  void remove(Product p) {
    _lines.remove(p.id);
    notifyListeners();
  }
}

final cart = CartController();
