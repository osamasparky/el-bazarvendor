import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import '../../main.export.dart';

class FormBuilderDropField<T> extends StatelessWidget {
  const FormBuilderDropField({
    super.key,
    required this.name,
    required this.itemCount,
    required this.itemBuilder,
    this.initialValue,
    this.hintText,
    this.validators,
    this.onChanged,
    this.onSaved,
    this.bottom,
    this.headerText,
    this.isRequired = false,
  });

  final void Function(T? value)? onChanged;
  final void Function(T? value)? onSaved;
  final Widget? Function()? bottom;
  final String? headerText;
  final String? hintText;
  final T? initialValue;
  final DropdownMenuItem<T> Function(BuildContext context, int index)
      itemBuilder;
  final int? itemCount;
  final String name;
  final List<FormFieldValidator<T>>? validators;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return FormBuilderField<T>(
      name: name,
      initialValue: initialValue,
      onChanged: onChanged,
      onSaved: onSaved,
      validator: FormBuilderValidators.compose(validators ?? []),
      builder: (state) => DropDownField<T>(
        hintText: hintText,
        itemCount: itemCount,
        itemBuilder: itemBuilder,
        onChanged: (value) => state.didChange(value),
        errorText: state.errorText,
        value: state.value,
        bottom: bottom,
        headerText: headerText,
        isRequired: isRequired,
      ),
    );
  }
}

/// dropdown_button2 4 takes [DropdownItem]s; callers keep building the
/// familiar [DropdownMenuItem] and it is converted here.
DropdownItem<T> toDropdownItem<T>(DropdownMenuItem<T> m) => DropdownItem<T>(
      value: m.value,
      enabled: m.enabled,
      onTap: m.onTap,
      alignment: m.alignment,
      child: m.child,
    );

class DropDownField<T> extends HookWidget {
  const DropDownField({
    super.key,
    required this.hintText,
    required this.itemCount,
    required this.itemBuilder,
    this.value,
    this.onChanged,
    this.errorText,
    this.headerText,
    this.bottom,
    this.isRequired = false,
  });

  final void Function(T? value)? onChanged;
  final Widget? Function()? bottom;
  final String? errorText;
  final String? headerText;
  final String? hintText;
  final DropdownMenuItem<T> Function(BuildContext context, int index)
      itemBuilder;
  final int? itemCount;
  final T? value;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    final bottomWidget = bottom?.call();
    // dropdown_button2 4 reads the selection from a ValueListenable.
    final selected = useValueNotifier<T?>(value);
    if (selected.value != value) selected.value = value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (headerText != null) ...[
          Text(
            headerText!,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ).markAsRequired(isRequired),
          const Gap(Insets.sm),
        ],
        DropdownButtonFormField2<T>(
          isExpanded: true,
          valueListenable: selected,
          decoration: InputDecoration(
            errorText: errorText,
            hintText: hintText,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 0,
            ),
            enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.transparent,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: context.colors.primary,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            hintStyle: const TextStyle(
              color: Colors.grey,
            ),
          ),
          hint: hintText != null ? Text(hintText!) : null,
          onChanged: onChanged,
          items: [
            for (int i = 0; i < (itemCount ?? 0); i++)
              toDropdownItem(itemBuilder(context, i)),
          ],
        ),
        if (bottomWidget != null) ...[
          bottomWidget,
        ]
      ],
    );
  }
}
