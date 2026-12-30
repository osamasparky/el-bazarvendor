import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/routes/go_route_name.dart';

import 'plan_action.dart';

/// One plan on offer: price, what it gives, and the single thing that can be
/// done with it now.
class PlanCard extends ConsumerWidget {
  const PlanCard({
    super.key,
    required this.plan,
    required this.history,
    required this.balance,
  });

  final SubscriptionPlan plan;

  /// Every plan this seller has had, newest first.
  final List<SubscriptionInfo> history;
  final num balance;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = TR.of(context);

    return ShadowContainer(
      padding: const EdgeInsets.all(Insets.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  plan.title,
                  style: context.textTheme.titleLarge?.bold,
                ),
              ),
              Text(
                plan.isFree ? tr.free_label : plan.amount.formate(),
                style: context.textTheme.titleLarge?.bold.copyWith(
                  color: context.colors.primary,
                ),
              ),
            ],
          ),
          const Gap(Insets.med),
          _Point(tr.plan_products_count(plan.totalProduct)),
          _Point(tr.plan_valid_for(plan.duration)),
          const Gap(Insets.med),
          _action(context, ref),
        ],
      ),
    );
  }

  Widget _action(BuildContext context, WidgetRef ref) {
    final tr = TR.of(context);
    final same = history.where((e) => e.plan.id == plan.id).toList();

    if (same.any((e) => e.isRequested)) {
      return SubmitButton(
        onPressed: null,
        child: Text(tr.server_word_requested),
      );
    }
    // The server gives the free plan once.
    if (plan.isFree && same.isNotEmpty) {
      return SubmitButton(onPressed: null, child: Text(tr.plan_used_before));
    }
    if (plan.amount > balance) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr.plan_low_balance(balance.formate()),
            style: TextStyle(color: context.colors.error),
          ),
          const Gap(Insets.med),
          SubmitButton(
            onPressed: (l) => RouteNames.deposit.pushNamed(context),
            child: Text(tr.deposit),
          ),
        ],
      );
    }

    final action = history.isEmpty ? PlanAction.subscribe : PlanAction.upgrade;
    return SubmitButton(
      onPressed: (l) => confirmPlanAction(
        context,
        ref,
        plan: plan,
        action: action,
      ),
      child: Text(
        action == PlanAction.subscribe ? tr.subscribe_now : tr.plan_update,
      ),
    );
  }
}

class _Point extends StatelessWidget {
  const _Point(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.check_rounded, size: 20, color: context.colors.primary),
          const Gap(Insets.med),
          Expanded(child: Text(text, style: context.textTheme.bodyLarge)),
        ],
      ),
    );
  }
}
