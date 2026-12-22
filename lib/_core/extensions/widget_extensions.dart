import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

extension TestWiEx on Text {
  Widget markAsRequired([bool isRequired = true]) {
    return Builder(
      builder: (context) {
        return Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: data,
                style: style,
              ),
              if (isRequired)
                TextSpan(
                  text: '*',
                  style: style?.copyWith(
                    color: context.colors.error,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
