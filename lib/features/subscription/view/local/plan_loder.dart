import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

class PlanLoader extends StatelessWidget {
  const PlanLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: Insets.padAll,
      children: [
        KShimmer.card(height: 200, width: double.infinity),
        const Gap(Insets.xl),
        for (var i = 0; i < 3; i++) ...[
          KShimmer.card(height: 150, width: double.infinity),
          const Gap(Insets.med),
        ],
      ],
    );
  }
}
