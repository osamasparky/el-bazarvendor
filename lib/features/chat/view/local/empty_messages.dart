import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

/// Shown when a message list has nothing in it. Scrolls, so pull to refresh works.
class EmptyMessages extends StatelessWidget {
  const EmptyMessages({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.action,
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
      children: [
        CircleAvatar(
          radius: 45,
          backgroundColor: context.colors.primary.withValues(alpha: .08),
          child: Icon(icon, size: 40, color: context.colors.primary),
        ),
        const Gap(Insets.xl),
        Text(
          title,
          textAlign: TextAlign.center,
          style: context.textTheme.titleLarge?.bold,
        ),
        const Gap(Insets.sm),
        Text(
          body,
          textAlign: TextAlign.center,
          style: context.textTheme.bodyLarge,
        ),
        if (action != null) ...[const Gap(Insets.xl), Center(child: action)],
      ],
    );
  }
}
