import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

import '../../controller/chat_ctrl.dart';

/// Report or block the customer of this chat (App Store guideline 1.2).
class CustomerSafetyMenu extends ConsumerWidget {
  const CustomerSafetyMenu({super.key, required this.id, required this.isBlocked});

  final String id;
  final bool isBlocked;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = TR.of(context);
    final ctrl = ref.read(chatMessageCtrlProvider(id).notifier);

    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert_rounded, color: context.colors.onSurface),
      onSelected: (value) async {
        switch (value) {
          case 'report':
            final result = await showDialog<(String, String)>(
              context: context,
              builder: (_) => const _ReportDialog(),
            );
            if (result != null) await ctrl.report(result.$1, result.$2);
          case 'unblock':
            await ctrl.setBlocked(false);
          default:
            final confirmed = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(tr.block_customer),
                content: Text(tr.block_customer_body),
                actions: [
                  TextButton(onPressed: () => ctx.pop(false), child: Text(tr.cancel)),
                  TextButton(
                    onPressed: () => ctx.pop(true),
                    style: TextButton.styleFrom(foregroundColor: ctx.colors.error),
                    child: Text(tr.block),
                  ),
                ],
              ),
            );
            if (confirmed == true) await ctrl.setBlocked(true);
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: 'report', child: _MenuRow(Icons.flag_outlined, tr.report_customer)),
        if (isBlocked)
          PopupMenuItem(value: 'unblock', child: _MenuRow(Icons.lock_open_rounded, tr.unblock_customer))
        else
          PopupMenuItem(value: 'block', child: _MenuRow(Icons.block_rounded, tr.block_customer)),
      ],
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 20), const Gap(10), Text(label)],
      );
}

class _ReportDialog extends HookWidget {
  const _ReportDialog();

  @override
  Widget build(BuildContext context) {
    final tr = TR.of(context);
    final details = useTextEditingController();
    final reason = useState('offensive');
    // Keys match ContentReport::REASONS on the server.
    final reasons = {
      'offensive': tr.reason_offensive,
      'harassment': tr.reason_harassment,
      'spam': tr.reason_spam,
      'fraud': tr.reason_fraud,
      'other': tr.reason_other,
    };

    return AlertDialog(
      scrollable: true,
      title: Text(tr.report_customer),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final MapEntry(:key, :value) in reasons.entries)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              onTap: () => reason.value = key,
              leading: Icon(
                reason.value == key ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                color: reason.value == key ? context.colors.primary : null,
              ),
              title: Text(value, style: context.textTheme.bodyLarge),
            ),
          const Gap(10),
          TextField(
            controller: details,
            maxLength: 500,
            maxLines: 3,
            minLines: 1,
            decoration: InputDecoration(hintText: tr.report_details_hint),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => context.pop(), child: Text(tr.cancel)),
        FilledButton(
          onPressed: () => context.pop((reason.value, details.text.trim())),
          child: Text(tr.send_report),
        ),
      ],
    );
  }
}
