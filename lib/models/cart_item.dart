/// Model untuk satu baris produk di keranjang belanja.
///
/// [quantity] menggunakan double agar mendukung layanan laundry berbasis kg.
class CartItem {
  CartItem({
    required this.id,
    required this.title,
    required this.price,
    this.quantity = 1,
    this.image = '',
    this.unit = '',
  });

  final String id;
  final String title;
  final double price;
  double quantity;

  /// Metadata tampilan agar informasi produk lama tetap tersedia di halaman kasir.
  final String image;
  final String unit;

  double get subtotal => price * quantity;
}
