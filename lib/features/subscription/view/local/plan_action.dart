import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

import '../../controller/subscription_ctrl.dart';

enum PlanAction {
  renew(1),
  upgrade(2),
  subscribe(3);

  const PlanAction(this.code);

  /// What [SubscriptionPlanCtrlNotifier.planAction] expects.
  final int code;
}

/// Says what will happen and what it costs, then does it.
Future<void> confirmPlanAction(
  BuildContext context,
  WidgetRef ref, {
  required SubscriptionPlan plan,
  required PlanAction action,
  String subscriptionUid = '',
}) {
  final tr = TR.of(context);
  final title = switch (action) {
    PlanAction.renew => tr.confirm_renew(plan.title),
    PlanAction.upgrade => tr.confirm_upgrade(plan.title),
    PlanAction.subscribe => tr.confirm_subscribe(plan.title),
  };
  final notes = [
    if (!plan.isFree) tr.plan_cost_note(plan.amount.formate()),
    if (action == PlanAction.upgrade) tr.upgrade_needs_approval,
  ];

  return showDialog<void>(
    context: context,
    builder: (_) => ConfirmDialog(
      title: title,
      displayMessage: notes.join('\n'),
      onConfirm: () => ref
          .read(subscriptionPlanProvider.notifier)
          .planAction(subscriptionUid, plan.id, action.code),
    ),
  );
}
