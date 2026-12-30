import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/features/add_product/controller/add_product_ctrl.dart';
import 'package:zeina_seller/features/settings/controller/auth_config_ctrl.dart';
import 'package:zeina_seller/main.export.dart';

import 'local.dart';
import 'sheets/tax_config_sheet.dart';

class ProductInfoList extends HookConsumerWidget {
  const ProductInfoList({
    super.key,
    required this.editingProduct,
  });

  final ProductModel? editingProduct;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productState = ref.watch(physicalStoreCtrlProvider(editingProduct));

    // Sections with nothing to choose from are left out.
    final hasTaxes = ref.watch(localAuthConfigProvider
        .select((v) => v?.taxConfigs.isNotEmpty ?? false));
    final hasShipping = ref.watch(localAuthConfigProvider
        .select((v) => v?.shippingInfo.isNotEmpty ?? false));

    return Column(
      children: [
        SectorButton(
          title: TR.of(context).product_attribute,
          isRequired: true,
          isComplete: productState.isAttributeValid(),
          onEditSheetWidget: ProductAttributeSheet(
            editingProduct: editingProduct,
          ),
        ),
        const Gap(Insets.lg),
        SectorButton(
          title: TR.of(context).product_categories,
          isRequired: true,
          isComplete: productState.isCategoryDone(),
          onEditSheetWidget: ProductCategoriesSheet(
            editingProduct: editingProduct,
          ),
        ),
        const Gap(Insets.lg),
        SectorButton(
          title: TR.of(context).product_brand,
          isComplete: productState.brandId != null,
          onEditSheetWidget: ProductBrandSheet(
            editingProduct: editingProduct,
          ),
        ),
        const Gap(Insets.lg),
        if (hasShipping) ...[
          SectorButton(
            isComplete: productState.shippingDeliveryIds.isNotNullOrEmpty(),
            title: TR.of(context).product_shipping,
            onEditSheetWidget: ProductShippingSheet(
              editingProduct: editingProduct,
            ),
          ),
          const Gap(Insets.lg),
        ],
        if (hasTaxes) ...[
          SectorButton(
            isComplete: productState.isTaxDataDone(),
            title: TR.current.tax_configuration,
            onEditSheetWidget: TaxConfigSheet(
              editingProduct: editingProduct,
            ),
          ),
          const Gap(Insets.lg),
        ],
        SectorButton(
          title: TR.of(context).product_warranty_policy,
          isComplete: productState.warrantyPolicy.isNotNullOrEmpty(),
          onEditSheetWidget: ProductWarrantyPolicySheet(
            editingProduct: editingProduct,
          ),
        ),
        const Gap(Insets.lg),
        SectorButton(
          title: TR.of(context).meta_data,
          isComplete: productState.isMetaDataDone(),
          onEditSheetWidget: ProductMetaSheet(
            editingProduct: editingProduct,
          ),
        ),
      ],
    );
  }
}
