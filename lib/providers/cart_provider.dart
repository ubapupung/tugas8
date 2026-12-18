import 'package:flutter/foundation.dart';
import 'package:kasirku/models/cart_item.dart';
import 'package:kasirku/models/product_model.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  CartItem? product(String id) {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  double productQty(String id) => product(id)?.quantity ?? 0;

  /// Menambahkan produk dari katalog ke keranjang.
  void addToCart(ProductModel product) {
    final existing = this.product(product.id);
    if (existing != null) {
      existing.quantity += 1;
    } else {
      product.qty = 1;
      _items.add(
        CartItem(
          id: product.id,
          title: product.name,
          price: product.price,
          quantity: 1,
          image: product.image,
          unit: product.unit,
        ),
      );
    }
    notifyListeners();
  }

  /// Menambah kuantitas item berdasarkan ID.
  void incrementQuantity(String id) {
    final item = product(id);
    if (item == null) return;
    item.quantity += 1;
    notifyListeners();
  }

  /// Mengurangi kuantitas item berdasarkan ID dan menghapusnya saat nol.
  void decrementQuantity(String id) {
    final item = product(id);
    if (item == null) return;

    item.quantity -= 1;
    if (item.quantity <= 0) {
      _items.removeWhere((cartItem) => cartItem.id == id);
    }
    notifyListeners();
  }

  /// Kompatibilitas dengan pemanggilan lama pada komponen kartu produk.
  void removeFromCart(ProductModel product) => decrementQuantity(product.id);

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  /// Total harga seluruh item (harga x kuantitas).
  double get totalAmount => _items.fold(
        0.0,
        (total, item) => total + item.subtotal,
      );

  /// Alias agar halaman lama yang memakai totalPrice tetap berjalan.
  double get totalPrice => totalAmount;

  int get totalItems =>
      _items.fold(0, (total, item) => total + item.quantity.toInt());
}
