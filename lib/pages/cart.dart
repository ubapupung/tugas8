import 'package:intl/intl.dart';
import 'package:kasirku/colors.dart';
import 'package:kasirku/components/components.dart';
import 'package:kasirku/models/cart_item.dart';
import 'package:kasirku/providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

/// Halaman keranjang/transaksi.
class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  String _rupiah(num value) => NumberFormat.currency(
        locale: 'id_ID',
        symbol: 'Rp ',
        decimalDigits: 0,
      ).format(value);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Transaksi')),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return const Center(child: Text('Keranjang masih kosong'));
          }

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const SubtitleText(text: 'Transaksi'),
              const Divider(height: 24),
              ...cart.items.map((item) => _cartItem(context, item)),
              const Divider(height: 24),
              const SubtitleText(text: 'Detail Transaksi'),
              const SizedBox(height: 12),
              _summaryRow('Jumlah item', '${cart.totalItems}'),
              _summaryRow('Jenis produk', '${cart.items.length}'),
              _summaryRow('Subtotal', _rupiah(cart.totalAmount)),
              _summaryRow('Pajak', _rupiah(0)),
              _summaryRow('Diskon', _rupiah(0)),
              const Divider(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RegularText.semiBold('Total Tagihan'),
                  RegularText.semiBold(_rupiah(cart.totalAmount)),
                ],
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: () => _confirmClearCart(context),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Kosongkan Keranjang'),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: Consumer<CartProvider>(
        builder: (context, cart, child) => cart.items.isEmpty
            ? const SizedBox.shrink()
            : SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Ringkasan transaksi siap diproses.'),
                        ),
                      );
                    },
                    child: Text('Lanjutkan • ${_rupiah(cart.totalAmount)}'),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _cartItem(BuildContext context, CartItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: item.image.isEmpty
                ? Container(
                    width: 52,
                    height: 52,
                    color: AppColors.secondary.withValues(alpha: .2),
                    child: const Icon(Icons.local_laundry_service),
                  )
                : Image.network(
                    item.image,
                    width: 52,
                    height: 52,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 52,
                      height: 52,
                      color: AppColors.secondary.withValues(alpha: .2),
                      child: const Icon(Icons.local_laundry_service),
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RegularText.semiBold(item.title),
                Text('${_rupiah(item.price)}${item.unit.isEmpty ? '' : ' / ${item.unit}'}'),
                Text('Subtotal: ${_rupiah(item.subtotal)}'),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Kurangi jumlah',
            onPressed: () => context
                .read<CartProvider>()
                .decrementQuantity(item.id),
            icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
          ),
          Text(
            _quantityLabel(item.quantity),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          IconButton(
            tooltip: 'Tambah jumlah',
            onPressed: () => context
                .read<CartProvider>()
                .incrementQuantity(item.id),
            icon: const Icon(Icons.add_circle_outline, color: Colors.green),
          ),
        ],
      ),
    );
  }

  String _quantityLabel(double quantity) => quantity == quantity.roundToDouble()
      ? quantity.toInt().toString()
      : quantity.toString();

  Widget _summaryRow(String title, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(title), Text(value)],
        ),
      );

  void _confirmClearCart(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Kosongkan keranjang?'),
        content: const Text('Semua produk dalam keranjang akan dihapus.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              context.read<CartProvider>().clearCart();
              Navigator.pop(dialogContext);
            },
            child: const Text('Ya, kosongkan'),
          ),
        ],
      ),
    );
  }
}
