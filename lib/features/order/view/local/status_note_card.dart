import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:zeina_seller/main.export.dart';

class StatusNoteCard extends StatelessWidget {
  const StatusNoteCard({
    super.key,
    required this.orderStatus,
  });

  final OrderStatus orderStatus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: ShadowContainer(
              child: Padding(
                padding: Insets.padAll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: Corners.smBorder,
                          color: orderStatus.paymentStatus.trWord ==
                                TR.current.server_word_unpaid
                              ? context.colors.error.withValues(alpha: .1)
                              : context.colors.errorContainer.withValues(alpha: .1),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5.0,
                            vertical: 2,
                          ),
                          child: Text(
                            orderStatus.paymentStatus.ifEmpty('—').trWord,
                            style: context.textTheme.bodyMedium!.copyWith(
                              color: orderStatus.paymentStatus.trWord ==
                                TR.current.server_word_unpaid
                                  ? context.colors.error
                                  : context.colors.errorContainer,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Gap(Insets.med),
                    Text(
                      '${TR.current.payment_note}: ${orderStatus.paymentNote.ifEmpty('—')}',
                      style: context.textTheme.bodyMedium,
                    ),
                    const Gap(Insets.sm),
                    Text(
                      orderStatus.createdAt,
                      style: context.textTheme.bodyMedium!.copyWith(
                        color: context.colors.onSurface.withValues(alpha: .7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Gap(Insets.med),
          Expanded(
            flex: 5,
            child: ShadowContainer(
              child: Padding(
                padding: Insets.padAll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: Corners.smBorder,
                            color: context.colors.primary),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5.0,
                            vertical: 2,
                          ),
                          child: Text(
                            orderStatus.deliveryStatus.ifEmpty('—').trWord,
                            style: context.textTheme.bodyMedium!.copyWith(
                              color: context.colors.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Gap(Insets.med),
                    Text(
                      '${TR.current.delivery_note}: ${orderStatus.deliveryNote.ifEmpty('—')}',
                      style: context.textTheme.bodyMedium,
                    ),
                    const Gap(Insets.sm),
                    Text(
                      orderStatus.createdAt,
                      style: context.textTheme.bodyMedium!.copyWith(
                        color: context.colors.onSurface.withValues(alpha: .7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
