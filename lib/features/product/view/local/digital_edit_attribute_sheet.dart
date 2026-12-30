import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:zeina_seller/features/add_product/controller/add_digital_ctrl.dart';
import 'package:zeina_seller/main.export.dart';

class DigitalAttributeBottomSheet extends HookConsumerWidget {
  const DigitalAttributeBottomSheet({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(GlobalKey<FormBuilderState>.new);

    final productState = ref.watch(digitalStoreCtrlProvider(product));

    final productCtrl = useCallback(
      () => ref.read(digitalStoreCtrlProvider(product).notifier),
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
                      for (var stock in [...?productState.attributes])
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: .5,
                              color: context.colors.primary,
                            ),
                            borderRadius: Corners.medBorder,
                          ),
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
                                              text: stock.name,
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
                                    child: FormBuilderTextField(
                                      name: 'attr_name_${stock.id}',
                                      initialValue: stock.name,
                                      textInputAction: TextInputAction.next,
                                      decoration: InputDecoration(
                                        hintText: TR.current.enter_attribute_name,
                                      ),
                                      validator:
                                          FormBuilderValidators.required(),
                                    ),
                                  ),
                                  const Gap(Insets.def),
                                  Flexible(
                                    child: FormBuilderTextField(
                                      name: 'attr_price_${stock.id}',
                                      initialValue: stock.price,
                                      textInputAction: TextInputAction.done,
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                      ],
                                      decoration: InputDecoration(
                                        hintText: TR.current.enter_price,
                                      ),
                                      validator:
                                          FormBuilderValidators.required(),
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

                l.value = true;
                productCtrl().addInfoFromMap(state.value);
                await productCtrl().updateProductData(product.uid);
                l.value = false;

                if (context.mounted) context.nPop();
              },
              child: Text(TR.of(context).update),
            ),
          ],
        ),
      ),
    );
  }
}
