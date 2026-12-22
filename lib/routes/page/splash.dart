import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

/// El-Bazar Seller launch screen: charcoal, so the seller app is easy to tell
/// apart from the customer app. Same colour as the native launch screen.
class SplashView extends ConsumerWidget {
  const SplashView({super.key});

  static const _ink = Color(0xFF2B2B2B);
  static const _cyan = Color(0xFF1EBCD9);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: _ink,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AssetsConst.logo, width: 150, semanticLabel: AppDefaults.appName),
            const SizedBox(height: 16),
            Text(
              TR.of(context).seller_center,
              style: context.textTheme.titleMedium?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 28),
            const SizedBox.square(
              dimension: 28,
              child: CircularProgressIndicator(strokeWidth: 3, color: _cyan),
            ),
          ],
        ),
      ),
    );
  }
}
