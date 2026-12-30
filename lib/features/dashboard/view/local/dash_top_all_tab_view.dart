import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/features/dashboard/view/local/top_information_card.dart';
import 'package:zeina_seller/features/settings/controller/settings_ctrl.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/routes/go_route_name.dart';

class DashTopAllCartTabView extends ConsumerWidget {
  const DashTopAllCartTabView({
    super.key,
    required this.dash,
  });
  final Dashboard dash;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showDigital = ref.watch(
            localSettingsProvider.select((s) => s?.config.digitalProducts)) ??
        false;
    final cards = [
      TopInformationCard(
        icon: AssetsConst.totalBalance,
        onTap: () => RouteNames.totalBalance.goNamed(context),
        title: dash.seller.balance.formate(),
        subTitle: TR.of(context).total_balance,
      ),
      TopInformationCard(
        icon: AssetsConst.withdraw,
        onTap: () => RouteNames.withdraw.goNamed(context),
        title: dash.overview.totalWithdrawAmount.formate(),
        subTitle: TR.of(context).total_withdraw,
      ),
      TopInformationCard(
        icon: AssetsConst.totalProduct,
        onTap: () => RouteNames.product.pushNamed(context),
        title: '${dash.overview.physicalProduct}',
        subTitle: TR.of(context).physical_product,
      ),
      if (showDigital)
        TopInformationCard(
          icon: AssetsConst.digitalProduct,
          onTap: () =>
              RouteNames.product.pushNamed(context, query: {'tab': '1'}),
          title: '${dash.overview.digitalProduct}',
          subTitle: TR.of(context).digital_product,
        ),
      TopInformationCard(
        icon: AssetsConst.totalOrder,
        onTap: () => RouteNames.order.pushNamed(context),
        title: '${dash.overview.totalOrder}',
        subTitle: TR.of(context).total_order,
      ),
      if (showDigital)
        TopInformationCard(
          icon: AssetsConst.digitalOrder,
          onTap: () => RouteNames.order.pushNamed(context, query: {'tab': '1'}),
          title: '${dash.overview.digitalOrder}',
          subTitle: TR.of(context).digital_order,
        ),
      TopInformationCard(
        icon: AssetsConst.deliveredOrder,
        onTap: () => RouteNames.order.pushNamed(context, query: {'sub': '5'}),
        title: '${dash.overview.deliveredOrder}',
        subTitle: TR.of(context).delivered_order,
      ),
      TopInformationCard(
        icon: AssetsConst.shippedOrder,
        onTap: () => RouteNames.order.pushNamed(context, query: {'sub': '4'}),
        title: '${dash.overview.shippedOrder}',
        subTitle: TR.of(context).shipped_order,
      ),
      TopInformationCard(
        icon: AssetsConst.canceledOrder,
        onTap: () => RouteNames.order.pushNamed(context, query: {'sub': '6'}),
        title: '${dash.overview.cancelOrder}',
        subTitle: TR.of(context).canceled_order,
      ),
      TopInformationCard(
        icon: AssetsConst.totalTicket,
        onTap: () =>
            RouteNames.messages.pushNamed(context, query: {'tab': '1'}),
        title: '${dash.overview.totalTicket}',
        subTitle: TR.of(context).total_ticket,
      ),
    ];
    return Column(
      children: [
        for (var i = 0; i < cards.length; i += 3) ...[
          if (i > 0) const Gap(Insets.med),
          Row(
            children: [
              for (var j = i; j < i + 3; j++) ...[
                if (j > i) const Gap(Insets.med),
                Expanded(
                  child: j < cards.length ? cards[j] : const SizedBox(),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}
