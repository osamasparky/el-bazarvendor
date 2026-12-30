import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:zeina_seller/features/add_product/controller/add_product_ctrl.dart';
import 'package:zeina_seller/main.export.dart';

class PhysicalStockBottomSheet extends HookConsumerWidget {
  const PhysicalStockBottomSheet({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(GlobalKey<FormBuilderState>.new);

    final productState = ref.watch(physicalStoreCtrlProvider(product));

    final productCtrl = useCallback(
      () => ref.read(physicalStoreCtrlProvider(product).notifier),
    );

    return SizedBox(
      height: context.height * .8,
      child: Padding(
        padding: Insets.padAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              TR.current.edit_stock,
              style: context.textTheme.titleLarge,
            ),
            const Gap(Insets.def),
            Expanded(
              flex: 8,
              child: SingleChildScrollView(
                child: FormBuilder(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var stock in product.stock)
                        ShadowContainer(
                          padding: Insets.padAll,
                          margin: const EdgeInsets.only(bottom: Insets.def),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  HostedImage.square(
                                    product.featuredImage,
                                    dimension: 70,
                                  ),
                                  const Gap(Insets.def),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.name,
                                        style: context.textTheme.bodyLarge,
                                      ),
                                      Text.rich(
                                        TextSpan(
                                          text: '${TR.current.attributes_label}: ',
                                          children: [
                                            TextSpan(
                                              text: stock.attribute.trWord,
                                              style: context
                                                  .textTheme.bodyMedium
                                                  ?.copyWith(
                                                color: context.colors.primary,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const Gap(Insets.med),
                              Row(
                                children: [
                                  Flexible(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          TR.current.price,
                                          style: context.textTheme.bodyLarge,
                                        ).markAsRequired(),
                                        FormBuilderTextField(
                                          name: 'price_${stock.attribute}',
                                          initialValue: stock.price.formate(),
                                          textInputAction: TextInputAction.next,
                                          keyboardType: TextInputType.number,
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                          ],
                                          decoration: InputDecoration(
                                            hintText: TR.current.enter_price,
                                          ),
                                          validator:
                                              FormBuilderValidators.required(),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Gap(Insets.def),
                                  Flexible(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          TR.current.stock,
                                          style: context.textTheme.bodyLarge,
                                        ).markAsRequired(),
                                        FormBuilderTextField(
                                          name: 'qty_${stock.attribute}',
                                          initialValue: stock.qty,
                                          textInputAction: TextInputAction.done,
                                          keyboardType: TextInputType.number,
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                          ],
                                          decoration: InputDecoration(
                                            hintText: TR.current.enter_stock,
                                          ),
                                          validator:
                                              FormBuilderValidators.required(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            SubmitButton(
              onPressed: (l) async {
                final state = formKey.currentState!;
                if (!state.saveAndValidate()) return;
                if (mapEquals(state.value, productState.attributeData)) {
                  Toaster.showError(TR.current.no_changes_made);
                  return;
                }
                l.value = true;
                productCtrl().setAttribute(state.value);
                await productCtrl().updateProductData(product.uid);
                l.value = false;

                // if (context.mounted) context.nPop();
              },
              child: Text(TR.of(context).update),
            ),
          ],
        ),
      ),
    );
  }
}
