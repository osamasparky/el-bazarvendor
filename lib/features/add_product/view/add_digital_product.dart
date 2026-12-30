import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';
import 'package:zeina_seller/features/add_product/controller/add_digital_ctrl.dart';
import 'package:zeina_seller/features/add_product/view/local/sheets/tax_config_sheet.dart';
import 'package:zeina_seller/main.export.dart';

import 'local/digital_product/custom_data_card.dart';
import 'local/local.dart';

class AddDigitalProductView extends HookConsumerWidget {
  const AddDigitalProductView(
    this.editingProduct, {
    super.key,
  });

  final ProductModel? editingProduct;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(GlobalKey<FormBuilderState>.new);

    final productState = ref.watch(digitalStoreCtrlProvider(editingProduct));
    final productCtrl = useCallback(
        () => ref.read(digitalStoreCtrlProvider(editingProduct).notifier));

    return Scaffold(
      appBar: AppBar(
        title: editingProduct != null
            ? Text(TR.of(context).update_digital_product)
            : Text(TR.of(context).add_digital_product),
      ),
      body: SingleChildScrollView(
        padding: Insets.padAll,
        child: FormBuilder(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BasicInformation(editingProduct: editingProduct),
              const Gap(Insets.lg),
              DigitalProductGallery(editingProduct: editingProduct),
              const Gap(Insets.med),
              CategoriesSelectionView(editingProduct: editingProduct),
              const Gap(Insets.med),
              ProductStock(editingProduct: editingProduct),
              const Gap(Insets.med),
              CustomDataCard(editingProduct: editingProduct),
              const Gap(Insets.med),
              TaxInfoCard(
                amounts: productState.taxAmounts,
                types: productState.taxTypes,
              ),
              const Gap(Insets.med),
              MetaDataCard(editingProduct: editingProduct),
              const Gap(Insets.lg),
              SubmitButton(
                onPressed: (isLoading) async {
                  final state = formKey.currentState!;
                  if (!state.saveAndValidate()) return;

                  final value = {...state.value};
                  final keys = state.fields.keys.toList();
                  value.removeWhere((key, value) => !keys.contains(key));

                  productCtrl().addInfoFromMap(value);

                  final productState =
                      ref.watch(digitalStoreCtrlProvider(editingProduct));

                  if (productState.categoryId.isNullOrEmpty()) {
                    Toaster.showError(TR.current.category_required);
                    return;
                  }
                  if (productState.featuredImage.isNullOrEmpty()) {
                    state.fields['featured_image']
                        ?.invalidate(TR.current.featured_image_required);
                    return;
                  }
                  if (productState.attributeNames.isNullOrEmpty()) {
                    Toaster.showError(TR.current.attributes_required);
                    return;
                  }

                  isLoading.value = true;
                  final saved = editingProduct != null
                      ? await productCtrl()
                          .updateProductData(editingProduct!.uid)
                      : await productCtrl().storeProductData();

                  isLoading.value = false;

                  if (saved && context.mounted) context.pop();
                },
                child: editingProduct != null
                    ? Text(TR.of(context).update_product)
                    : Text(TR.of(context).add_product),
              ),
              const Gap(Insets.lg),
            ],
          ),
        ),
      ),
    );
  }
}
