import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:zeina_seller/features/auth/controller/auth_ctrl.dart';
import 'package:zeina_seller/features/dashboard/view/local/local.dart';
import 'package:zeina_seller/features/seller_info/controller/seller_info_ctrl.dart';
import 'package:zeina_seller/features/settings/controller/settings_ctrl.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/routes/routes.dart';

import 'local/profile_button.dart';

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sellerData = ref.watch(sellerCtrlProvider);
    final hasCurrencies = ref.watch(
      localSettingsProvider.select((v) => (v?.currencies.length ?? 0) > 1),
    );
    final gap = context.onMobile ? Insets.lg : Insets.xl;
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(TR.of(context).profile),
      //   actions: [
      //     IconButton(
      //       onPressed: () {
      //         ref.read(themeModeProvider.notifier).toggleTheme();
      //       },
      //       icon: Icon(context.isDark ? Icons.light_mode : Icons.dark_mode),
      //     ),
      //   ],
      // ),
      body: RefreshIndicator(
        onRefresh: () async => ref.read(sellerCtrlProvider.notifier).reload(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              sellerData.when(
                loading: () => Loader.shimmer(200, context.width),
                error: (e, s) => ErrorView(e, s, invalidate: sellerCtrlProvider),
                data: (seller) => ShadowContainer(
                  child: Padding(
                    padding: Insets.padAll,
                    child: Column(
                      children: [
                        const SizedBox(width: double.infinity),
                        const Gap(30),
                        Stack(
                          children: [
                            CircleImage(
                              seller.image,
                              radius: 60,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () => RouteNames.accountSettings
                                    .pushNamed(context),
                                child: CircleAvatar(
                                  backgroundColor: context.colors.primary,
                                  child: SvgPicture.asset(
                                    AssetsConst.edit,
                                    height: 20,
                                    colorFilter: ColorFilter.mode(
                                      context.colors.onPrimary,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        const Gap(Insets.med),
                        Text(
                          seller.name.ifEmpty(seller.username),
                          style: context.textTheme.titleLarge,
                        ),
                        Text(
                          seller.phone.ifEmpty('—'),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Gap(Insets.lg),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: Insets.padH,
                child: Column(
                  children: [
                    const Gap(Insets.lg),
                    ShadowContainer(
                      child: Padding(
                        padding: Insets.padAll,
                        child: Column(
                          children: [
                            ProfileButton(
                              title: TR.of(context).seller_profile,
                              onTap: () =>
                                  RouteNames.accountSettings.pushNamed(context),
                            ),
                            Gap(gap),
                            ProfileButton(
                              title: TR.of(context).store_info,
                              onTap: () => RouteNames.storeInformation
                                  .pushNamed(context),
                            ),
                            Gap(gap),
                            ProfileButton(
                              title: TR.of(context).links_menu,
                              onTap: () => RouteNames.storeLinks
                                  .pushNamed(context),
                            ),
                            Gap(gap),
                            ProfileButton(
                              title: TR.of(context).withdraw,
                              onTap: () =>
                                  RouteNames.withdraw.pushNamed(context),
                            ),
                            Gap(gap),
                            ProfileButton(
                              title: TR.current.deposit,
                              onTap: () =>
                                  RouteNames.deposit.pushNamed(context),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Gap(Insets.lg),
                    ShadowContainer(
                      child: Padding(
                        padding: Insets.padAll,
                        child: Column(
                          children: [
                            ProfileButton(
                              title: TR.of(context).add_product,
                              onTap: () {
                                showModalBottomSheet(
                                  showDragHandle: true,
                                  context: Get.context!,
                                  isScrollControlled: true,
                                  builder: (BuildContext context) {
                                    return const ProductAddSheet();
                                  },
                                );
                              },
                            ),
                            Gap(gap),
                            ProfileButton(
                              title: TR.of(context).subscription_plan,
                              onTap: () =>
                                  RouteNames.subscription.pushNamed(context),
                            ),
                            Gap(gap),
                            ProfileButton(
                              title: TR.of(context).all_product,
                              onTap: () =>
                                  RouteNames.product.pushNamed(context),
                            ),
                            Gap(gap),
                            ProfileButton(
                              title: TR.of(context).order,
                              onTap: () => RouteNames.order.pushNamed(context),
                            ),
                            Gap(gap),
                            ProfileButton(
                              title: TR.of(context).account_settlement,
                              onTap: () =>
                                  RouteNames.totalBalance.pushNamed(context),
                            ),
                            Gap(gap),
                            ProfileButton(
                              title: TR.of(context).ticket,
                              onTap: () =>
                                  RouteNames.messages
                    .pushNamed(context, query: {'tab': '1'}),
                            ),
                            Gap(gap),
                            // Nothing to choose while the site has one currency.
                            if (hasCurrencies) ...[
                              ProfileButton(
                                title: TR.of(context).currency,
                                onTap: () =>
                                    RouteNames.currency.pushNamed(context),
                              ),
                              Gap(gap),
                            ],
                            ProfileButton(
                              title: TR.current.kycLogs,
                              onTap: () =>
                                  RouteNames.kycLogs.pushNamed(context),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Gap(Insets.lg),
                    ShadowContainer(
                      child: Padding(
                        padding: Insets.padAll,
                        child: Column(
                          children: [
                            ProfileButton(
                              title: TR.of(context).change_password,
                              onTap: () =>
                                  RouteNames.updatePass.pushNamed(context),
                            ),
                            Gap(context.onMobile ? Insets.lg : Insets.xl),
                            ProfileButton(
                              title: TR.of(context).logout,
                              onTap: () {
                                ref.read(authCtrlProvider.notifier).logout();
                              },
                            ),
                            Gap(context.onMobile ? Insets.lg : Insets.xl),
                            ProfileButton(
                              title: TR.of(context).privacy_policy,
                              // The site page "سياسة الخصوصية" (page 16).
                              onTap: () => URLHelper.url('${Endpoints.baseUrl}/pages/privacy-policy/16'),
                            ),
                            Gap(context.onMobile ? Insets.lg : Insets.xl),
                            ProfileButton(
                              title: TR.of(context).delete_account,
                              onTap: () => _confirmDeleteAccount(context, ref),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Gap(100),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDeleteAccount(BuildContext context, WidgetRef ref) async {
    final tr = TR.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr.delete_account_title),
        content: Text(tr.delete_account_body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(tr.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: Theme.of(ctx).colorScheme.error),
            child: Text(tr.delete_account_confirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(authCtrlProvider.notifier).deleteAccount();
  }
}
