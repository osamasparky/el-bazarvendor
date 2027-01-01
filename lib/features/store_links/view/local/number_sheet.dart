import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/theme/eb_tokens.dart';

import '../../controller/store_links_ctrl.dart';
import '../store_links_view.dart';
import 'eb_page.dart';
import 'store_links_kit.dart';

/// V-NumberNew: add a number, or edit [number].
Future<void> showNumberSheet(BuildContext context, [StoreNumber? number]) => showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: false,
      backgroundColor: EbColors.ground,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (ctx) => Theme(data: ebTheme(ctx), child: _NumberSheet(number)),
    );

class _NumberSheet extends HookConsumerWidget {
  const _NumberSheet(this.number);

  final StoreNumber? number;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = TR.of(context);
    final type = useState(number?.type ?? 'whatsapp');
    final phone = useTextEditingController(text: number?.display);
    final label = useTextEditingController(text: number?.label);
    final visible = useState(number?.isVisible ?? true);
    final error = useState<String?>(null);
    final saving = useState(false);

    Future<void> run(Future<bool> Function(StoreLinksCtrl ctrl) action) async {
      saving.value = true;
      final done = await action(ref.read(storeLinksCtrlProvider.notifier));
      if (!context.mounted) return;
      saving.value = false;
      if (done) Navigator.of(context).pop();
    }

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 22 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Center(
            child: Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(color: const Color(0xFFDDD8D5), borderRadius: BorderRadius.circular(9)),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  number == null ? tr.links_new_number : tr.links_edit_number,
                  style: ebText(19, 32, FontWeight.w700),
                ),
              ),
              if (number != null)
                IconButton(
                  tooltip: tr.delete,
                  onPressed: saving.value
                      ? null
                      : () async {
                          if (await confirmDelete(context, number!.label.ifEmpty(number!.display))) {
                            await run((ctrl) => ctrl.delete('numbers', number!.id));
                          }
                        },
                  icon: const StoreIcon('trash', color: EbColors.danger),
                ),
            ],
          ),
          _TypePicker(value: type.value, onChanged: (v) => type.value = v),
          EbField(
            label: tr.links_number,
            controller: phone,
            hint: '01x xxxx xxxx',
            isLtr: true,
            keyboard: TextInputType.phone,
            maxLength: 25,
            error: error.value,
            onChanged: (_) => error.value = null,
          ),
          EbField(
            label: tr.links_number_for,
            controller: label,
            hint: tr.links_number_for_hint,
            maxLength: 40,
          ),
          Row(
            children: [
              Expanded(child: Text(tr.links_shows_on_page, style: ebText(16, 28))),
              EbSwitch(
                value: visible.value,
                label: tr.links_shows_on_page,
                onChanged: (v) async {
                  visible.value = v;
                  return true;
                },
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: EbButton(
                  tr.links_save_number,
                  loading: saving.value,
                  onTap: () {
                    if (phone.text.trim().isEmpty) {
                      error.value = tr.links_number_empty;
                      return;
                    }
                    run(
                      (ctrl) => ctrl.saveNumber({
                        if (number != null) 'id': number!.id,
                        'type': type.value,
                        'number': phone.text.trim(),
                        'label': label.text.trim(),
                        'is_visible': visible.value ? 1 : 0,
                      }),
                    );
                  },
                ),
              ),
              const Gap(10),
              Expanded(
                child: EbButton(tr.cancel, kind: EbButtonKind.quiet, onTap: () => Navigator.of(context).pop()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TypePicker extends StatelessWidget {
  const _TypePicker({required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final tr = TR.of(context);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: EbColors.navOpen, borderRadius: BorderRadius.circular(EbRadius.pill)),
      child: Row(
        children: [
          for (final (key, name) in [
            ('whatsapp', tr.links_whatsapp),
            ('call', tr.links_calls),
            ('both', tr.links_both),
          ])
            Expanded(
              child: Semantics(
                button: true,
                selected: key == value,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(key),
                  child: Container(
                    height: 44,
                    alignment: Alignment.center,
                    decoration: key == value
                        ? BoxDecoration(
                            color: EbColors.ground,
                            borderRadius: BorderRadius.circular(EbRadius.pill),
                            border: Border.all(color: EbColors.cyan, width: 2),
                          )
                        : null,
                    child: Text(name, style: ebText(14, 22, key == value ? FontWeight.w700 : FontWeight.w600)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
