import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/features/seller_info/controller/seller_info_ctrl.dart';
import 'package:zeina_seller/main.export.dart';

import '../controller/subscription_ctrl.dart';
import 'local/current_plan_card.dart';
import 'local/plan_card.dart';
import 'local/plan_history.dart';
import 'local/plan_loder.dart';

/// The seller's plan, the plans on offer, and the earlier ones, on one page.
class SubscriptionView extends ConsumerWidget {
  const SubscriptionView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subsData = ref.watch(subscriptionListCtrlProvider);
    final plansData = ref.watch(subscriptionPlanProvider);
    final sellerData = ref.watch(sellerCtrlProvider);
    final tr = TR.of(context);

    void reload() {
      ref.invalidate(subscriptionListCtrlProvider);
      ref.invalidate(subscriptionPlanProvider);
      ref.invalidate(sellerCtrlProvider);
    }

    final error = subsData.error ?? plansData.error ?? sellerData.error;
    final subs = subsData.value;
    final plans = plansData.value;
    final seller = sellerData.value;

    Widget body() {
      if (subs == null || plans == null || seller == null) {
        if (error != null) return ErrorView(error, null, onReload: reload);
        return const PlanLoader();
      }

      final all = subs.listData;
      final running = all.where((e) => e.isRunning).firstOrNull;
      final requested = all.where((e) => e.isRequested).toList();
      final past = all
          .where((e) => e.uid != running?.uid && !e.isRequested)
          .toList();
      final others = plans.where((e) => e.id != running?.plan.id).toList();

      return RefreshIndicator(
        onRefresh: () async => reload(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: Insets.padAll,
          children: [
            if (running != null)
              CurrentPlanCard(subscription: running)
            else
              WarningBox(
                !seller.shop.isShopActive
                    ? tr.shop_waiting_approval
                    : all.isEmpty
                        ? tr.do_not_have_any_subscription
                        : tr.plan_expired_note,
                type: WarningBoxType.info,
              ),
            for (final r in requested) ...[
              const Gap(Insets.med),
              WarningBox(
                tr.plan_pending_note(r.plan.title),
                type: WarningBoxType.info,
              ),
            ],
            const Gap(Insets.xl),
            Text(
              tr.available_plans,
              style: context.textTheme.titleLarge?.bold,
            ),
            const Gap(Insets.med),
            if (others.isEmpty)
              Text(tr.no_other_plans, style: context.textTheme.bodyLarge)
            else
              for (final plan in others)
                Padding(
                  padding: const EdgeInsets.only(bottom: Insets.med),
                  child: PlanCard(
                    plan: plan,
                    history: all,
                    balance: seller.balance,
                  ),
                ),
            if (past.isNotEmpty) ...[
              const Gap(Insets.med),
              PlanHistory(subscriptions: past, page: subs),
            ],
            Gap(context.mq.viewPadding.bottom + Insets.xl),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(tr.subscription_plan)),
      body: body(),
    );
  }
}
