import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/routes/routes.dart';

class CustomerChatCard extends HookConsumerWidget {
  const CustomerChatCard({
    super.key,
    required this.customer,
  });
  final Customer customer;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final last = customer.lastMessage;
    final unread = last != null && !last.isMine && !last.isSeen;

    return ShadowContainer(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        onTap: () => RouteNames.customerChat
            .pushNamed(context, pathParams: {'id': '${customer.id}'}),
        leading: CircleImage(customer.image, radius: 24, useBorder: false),
        title: Text(
          customer.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.bodyLarge?.bold,
        ),
        subtitle: last == null
            ? null
            : Text(
                last.message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: unread ? context.textTheme.bodyMedium?.bold : null,
              ),
        trailing: last == null
            ? null
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(last.readableTime, style: context.textTheme.bodySmall),
                  if (unread) ...[
                    const Gap(Insets.xs),
                    DecoratedContainer(
                      color: context.colors.primary.withValues(alpha: .1),
                      padding: Insets.padSym(2, 8),
                      borderRadius: Corners.med,
                      child: Text(
                        TR.current.new_label,
                        style: context.textTheme.bodySmall?.bold
                            .copyWith(color: context.colors.primary),
                      ),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
