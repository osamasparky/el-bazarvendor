import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

import '../../controller/subscription_ctrl.dart';

class PlanHistory extends ConsumerWidget {
  const PlanHistory({
    super.key,
    required this.subscriptions,
    required this.page,
  });

  final List<SubscriptionInfo> subscriptions;
  final PagedItem<SubscriptionInfo> page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = TR.of(context);
    final ctrl = ref.read(subscriptionListCtrlProvider.notifier);
    final next = page.pagination?.nextPageUrl;
    final previous = page.pagination?.prevPageUrl;

    return ShadowContainer(
      child: ExpansionTile(
        shape: const Border(),
        title: Text(tr.subscription_history),
        children: [
          for (final sub in subscriptions)
            ListTile(
              title: Text(sub.plan.title),
              subtitle: Text('${sub.date}\n${tr.expire_date} ${sub.expiryDate}'),
              isThreeLine: true,
              trailing: Text(
                sub.status.trWord,
                style: TextStyle(color: sub.statusColor),
              ),
            ),
          if (next != null || previous != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed:
                      previous == null ? null : () => ctrl.listByUrl(previous),
                  child: Text(tr.previous),
                ),
                TextButton(
                  onPressed: next == null ? null : () => ctrl.listByUrl(next),
                  child: Text(tr.next),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
