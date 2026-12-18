import 'package:kasirku/extentions/currency_extension.dart';
import 'package:kasirku/models/product_model.dart';
import 'package:kasirku/providers/cart_provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kasirku/colors.dart';
import 'package:kasirku/components/components.dart';
import 'package:kasirku/pages/manage.dart';
import 'package:provider/provider.dart';

class CardProduct extends StatelessWidget {
  const new({super.key, this.isProductPage = false, required this.data, this.qty = 0});

  final bool isProductPage;
  final ProductModel data;
  final double qty;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final currentQty = cart.productQty(data.id);

    void addProduct() {
      context.read<CartProvider>().addToCart(data);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('${data.name} ditambahkan ke keranjang'),
            duration: const Duration(seconds: 1),
          ),
        );
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.secondary.withValues(alpha: .3)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(data.image, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.local_laundry_service, size: 42))),
              ),
            ),
          ),
          const SizedBox(height: 4),
          RegularText(text: data.name, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.start),
          const SizedBox(height: 2),
          SubtitleText(text: '${data.price.currency} / ${data.unit}'),
          const SizedBox(height: 8),
          if (isProductPage)
            SizedBox(
              height: 32,
              child: Row(
                spacing: 12,
                children: [
                  Expanded(child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(padding: EdgeInsets.zero, backgroundColor: AppColors.danger),
                    child: const Text('Hapus', style: TextStyle(fontSize: 12)),
                  )),
                  Expanded(child: ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ManagePage(produk: data.name))),
                    style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                    child: const Text('Edit', style: TextStyle(fontSize: 12)),
                  )),
                ],
              ),
            )
          else if (currentQty > 0)
            Container(
              height: 36,
              decoration: BoxDecoration(color: AppColors.secondary.withValues(alpha: .3), borderRadius: BorderRadius.circular(8)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints.tightFor(width: 36, height: 36),
                    onPressed: () => context.read<CartProvider>().removeFromCart(data),
                    icon: const Icon(LucideIcons.minus, size: 18),
                  ),
                  Expanded(child: Text(currentQty.toInt().toString(), textAlign: TextAlign.center)),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints.tightFor(width: 36, height: 36),
                    onPressed: addProduct,
                    icon: const Icon(LucideIcons.plus, size: 18),
                  ),
                ],
              ),
            )
          else
            SizedBox(
              height: 32,
              child: ElevatedButton(
                onPressed: addProduct,
                style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                child: const Text('Tambah', style: TextStyle(fontSize: 12)),
              ),
            ),
        ],
      ),
    );
  }
}
