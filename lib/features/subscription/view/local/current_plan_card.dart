import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

import 'plan_action.dart';

class CurrentPlanCard extends ConsumerWidget {
  const CurrentPlanCard({super.key, required this.subscription});

  final SubscriptionInfo subscription;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = TR.of(context);
    final plan = subscription.plan;
    final on = context.colors.onPrimary;

    return Container(
      padding: const EdgeInsets.all(Insets.xl),
      decoration: BoxDecoration(
        color: context.colors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr.current_plan,
            style: context.textTheme.bodyLarge?.copyWith(color: on),
          ),
          const Gap(Insets.xs),
          Text(
            plan.title,
            style: context.textTheme.headlineSmall?.bold.copyWith(color: on),
          ),
          const Gap(Insets.xl),
          Row(
            children: [
              _Figure('${subscription.totalProduct}', tr.products_left, on),
              if (subscription.daysLeft != null)
                _Figure('${subscription.daysLeft}', tr.days_left, on),
            ],
          ),
          const Gap(Insets.lg),
          Text(
            '${tr.expire_date} ${subscription.expiryDate}',
            style: context.textTheme.bodyMedium?.copyWith(color: on),
          ),
          if (!plan.isFree) ...[
            const Gap(Insets.lg),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: on,
                side: BorderSide(color: on),
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: () => confirmPlanAction(
                context,
                ref,
                plan: plan,
                action: PlanAction.renew,
                subscriptionUid: subscription.uid,
              ),
              child: Text('${tr.renew} · ${plan.amount.formate()}'),
            ),
          ],
        ],
      ),
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure(this.value, this.label, this.color);

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: context.textTheme.headlineMedium?.bold.copyWith(color: color),
          ),
          Text(
            label,
            style: context.textTheme.bodyMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
