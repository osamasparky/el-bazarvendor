import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

enum WarningBoxType { warning, info }

class WarningBox extends StatelessWidget {
  const WarningBox(this.message, {super.key, this.type});

  final String message;
  final WarningBoxType? type;

  @override
  Widget build(BuildContext context) {
    final color = switch ((type ?? WarningBoxType.warning)) {
      WarningBoxType.warning => context.colors.error,
      WarningBoxType.info => Colors.blue,
    };
    return DecoratedContainer(
      borderColor: color,
      borderRadius: Corners.med,
      borderWidth: .3,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      alignment: Alignment.center,
      color: color.withOpacity(.1),
      child: Text(
        message,
        style: context.textTheme.titleMedium?.copyWith(color: color),
      ),
    );
  }
}
