import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/routes/go_route_name.dart';

class ErrorRoutePage extends StatelessWidget {
  const ErrorRoutePage({super.key, this.error});
  final Object? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '404',
              style: context.textTheme.headlineMedium,
            ),
            const SizedBox(height: 5),
            Text(
              TR.current.something_went_wrong_msg,
              style: context.textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            Text(
              '$error',
              style: context.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextButton.icon(
              onPressed: () => RouteNames.home.goNamed(context),
              icon: const Icon(Icons.arrow_back),
              label: Text(TR.of(context).goToHome),
            ),
          ],
        ),
      ),
    );
  }
}
