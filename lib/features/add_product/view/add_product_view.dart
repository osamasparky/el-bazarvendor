import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';
import 'package:zeina_seller/features/add_product/controller/add_product_ctrl.dart';
import 'package:zeina_seller/main.export.dart';

import 'local/local.dart';

class AddProductView extends HookConsumerWidget {
  const AddProductView({
    super.key,
    required this.editingProduct,
  });

  final ProductModel? editingProduct;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productCtrl = useCallback(
        () => ref.read(physicalStoreCtrlProvider(editingProduct).notifier));

    final formKey = useMemoized(GlobalKey<FormBuilderState>.new);

    return Scaffold(
      appBar: AppBar(
        title: editingProduct != null
            ? Text(TR.of(context).update_product)
            : Text(TR.of(context).add_product),
      ),
      body: GestureDetector(
        onTap: () => hideSoftKeyboard(),
        child: SingleChildScrollView(
          padding: Insets.padH,
          child: FormBuilder(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(Insets.med),
                ProductBasicInformation(editingProduct: editingProduct),
                const Gap(Insets.lg),
                ProductGallery(editingProduct: editingProduct),
                const Gap(Insets.lg),
                ProductInfoList(editingProduct: editingProduct),
                const Gap(Insets.lg),
                SubmitButton(
                  onPressed: (l) async {
                    final state = formKey.currentState!;
                    if (!state.saveAndValidate()) return;

                    productCtrl().addInfoFromMap(state.value);
                    final productState =
                        ref.watch(physicalStoreCtrlProvider(editingProduct));

                    if (productState.featuredImage.isNullOrEmpty()) {
                      state.fields['featured_image']
                          ?.invalidate(TR.current.featured_image_required);
                      return;
                    }
                    if (productState.gallery.isNullOrEmpty()) {
                      state.fields['gallery_image']
                          ?.invalidate(TR.current.gallery_required);
                      return;
                    }
                    var validate = productState.validateRequired();
                    if (!validate.$1) {
                      Toaster.showError(validate.$2);
                      return;
                    }

                    l.value = true;
                    final saved = editingProduct != null
                        ? await productCtrl()
                            .updateProductData(editingProduct!.uid)
                        : await productCtrl().storeProductData();
                    l.value = false;

                    if (saved && context.mounted && editingProduct == null) {
                      context.pop();
                    }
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
      ),
    );
  }
}
