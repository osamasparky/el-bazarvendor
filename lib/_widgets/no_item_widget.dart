import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:zeina_seller/main.export.dart';

class NoItemWidget extends StatelessWidget {
  const NoItemWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          height: 80,
          AssetsConst.noItem,
        ),
        const Gap(Insets.med),
        Text(
          TR.current.no_item_found,
          style: context.textTheme.titleLarge,
        ),
        const Gap(Insets.lg),
      ],
    );
  }
}
