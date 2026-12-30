import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:zeina_seller/features/settings/controller/auth_config_ctrl.dart';
import 'package:zeina_seller/features/seller_info/controller/seller_info_ctrl.dart';
import 'package:zeina_seller/features/settings/controller/settings_ctrl.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/routes/go_route_config.dart';
import 'package:zeina_seller/routes/go_route_name.dart';

class ProductQuickActionCard extends StatelessWidget {
  const ProductQuickActionCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ShadowContainer(
      child: Padding(
        padding: Insets.padAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              TR.of(context).Product,
              style: context.textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(),
            const Gap(Insets.med),
            ShadowContainer(
              width: double.infinity,
              child: Padding(
                padding: Insets.padAll,
                child: Column(
                  children: [
                    const Gap(Insets.med),
                    SvgPicture.asset(
                      AssetsConst.addProduct,
                      height: context.onTab ? 150 : 90,
                    ),
                    const Gap(Insets.med),
                    Text(
                      TR.of(context).add_product_title,
                      style:
                          context.onTab ? context.textTheme.titleLarge : null,
                      textAlign: TextAlign.center,
                    ),
                    if (context.onTab) const Gap(Insets.lg),
                    SizedBox(
                      height: context.onTab ? 60 : 40,
                      width: context.onTab ? context.width / 4 : null,
                      child: FilledButton(
                        onPressed: () {
                          showModalBottomSheet(
                            showDragHandle: true,
                            context: Get.context!,
                            isScrollControlled: true,
                            builder: (BuildContext context) {
                              return const ProductAddSheet();
                            },
                          );
                        },
                        child: Text(
                          TR.of(context).add_product,
                        ),
                      ),
                    ),
                    const Gap(Insets.med),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductAddSheet extends HookConsumerWidget {
  const ProductAddSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(authConfigCtrlProvider);
    final seller = ref.watch(sellerCtrlProvider);
    final tr = TR.of(context);
    final showDigital = ref.watch(
            localSettingsProvider.select((s) => s?.config.digitalProducts)) ??
        false;

    // Ask the server each time: the copy saved on the phone can be older than
    // an approval or a new plan.
    useEffect(() {
      Future.microtask(() => ref.invalidate(authConfigCtrlProvider));
      return null;
    }, const []);

    final error = config.error ?? seller.error;
    if (config.isLoading || seller.isLoading) {
      return const SizedBox(height: 220, child: Loader());
    }
    if (error != null) {
      return SizedBox(
        height: context.height * 0.45,
        child: ErrorView(
          error,
          null,
          onReload: () {
            ref.invalidate(sellerCtrlProvider);
            ref.invalidate(authConfigCtrlProvider);
          },
        ),
      );
    }

    final auth = config.requireValue;
    final left = auth.subscription?.totalProduct ?? 0;
    final blocked = !seller.requireValue.shop.isShopActive
        ? tr.shop_waiting_approval
        : !auth.runningSubscription
            ? tr.do_not_have_any_subscription
            : left < 1
                ? tr.no_products_left
                : null;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (blocked == null)
            SvgPicture.asset(
              AssetsConst.productAdd,
              height: 80,
              colorFilter: ColorFilter.mode(
                context.colors.primary,
                BlendMode.srcIn,
              ),
            )
          else
            Lottie.asset(AssetsConst.warning, height: 80),
          const Gap(Insets.lg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              blocked ?? tr.add_product_title,
              style: context.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),
          const Gap(Insets.lg),
          if (blocked != null)
            SubmitButton(
              height: 45,
              padding: Insets.padAll,
              onPressed: (l) {
                context.nPop();
                RouteNames.subscription.pushNamed(Get.context!);
              },
              child: Text(tr.available_plans),
            )
          else
            Padding(
              padding: Insets.padH,
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        context.nPop();
                        RouteNames.addProduct.pushNamed(context);
                      },
                      child: ShadowContainer(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 20.0,
                            horizontal: 5,
                          ),
                          child: Column(
                            children: [
                              SvgPicture.asset(
                                AssetsConst.totalProduct,
                                height: 40,
                              ),
                              const Gap(Insets.med),
                              Text(
                                showDigital
                                    ? tr.add_physical_product
                                    : tr.add_product,
                                style: context.textTheme.bodyLarge,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (showDigital) ...[
                    const Gap(Insets.med),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          context.nPop();
                          RouteNames.addDigitalProduct.pushNamed(context);
                        },
                        child: ShadowContainer(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 20.0,
                              horizontal: 5,
                            ),
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  AssetsConst.digitalProduct,
                                  height: 40,
                                ),
                                const Gap(Insets.med),
                                Text(
                                  TR.of(context).add_digital_product,
                                  style: context.textTheme.bodyLarge,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          const Gap(Insets.xl),
        ],
      ),
    );
  }
}
