import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

class SplashView extends ConsumerWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 20),
            Text(
              AppDefaults.appName,
              style: context.textTheme.titleLarge,
            ),
          ],
        ),
      ),
    );
  }
}
