part of '../checkout.dart';

class _ItemCheckoutSection extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Row(
          spacing: 12,
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.secondary.withValues(alpha: .3),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  'https://png.pngtree.com/png-clipart/20230925/original/pngtree-washing-machine-icon-laundry-in-progress-modern-home-appliance-dry-vector-png-image_12759901.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  RegularText.semiBold('Cuci Setrika Reguler'),
                  RegularText(text: '10.000 / kg'),
                ],
              ),
            ),
            InkWell(
              onTap: () {},
              child: Icon(LucideIcons.squareMinus, color: AppColors.danger),
            ),
            RegularText.semiBold('1'),
            InkWell(
              onTap: () {},
              child: Icon(LucideIcons.squarePlus, color: AppColors.primary),
            ),
          ],
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 12);
      },
      itemCount: 2,
    );
  }
}
