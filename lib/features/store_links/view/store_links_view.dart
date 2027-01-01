import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/routes/go_route_name.dart';
import 'package:zeina_seller/theme/eb_tokens.dart';

import '../controller/store_links_ctrl.dart';
import '../repository/store_links_repo.dart';
import 'local/eb_page.dart';
import 'local/number_sheet.dart';
import 'local/store_links_kit.dart';

/// V-Links: the seller's numbers and links. Add, edit, order, show or hide.
class StoreLinksView extends ConsumerWidget {
  const StoreLinksView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = TR.of(context);
    final linksData = ref.watch(storeLinksCtrlProvider);

    return linksData.when(
      skipLoadingOnRefresh: true,
      loading: () => EbPage(title: tr.links_title, child: const Loader()),
      error: (e, s) => EbPage(title: tr.links_title, child: ErrorView(e, s, invalidate: storeLinksCtrlProvider)),
      data: (data) => EbPage(
        title: tr.links_title,
        bottom: [
          EbButton(tr.links_add_link, icon: 'plus', onTap: () => RouteNames.storeLinkEdit.pushNamed(context)),
          if (data.publicUrl != null && data.isPageOpen)
            Center(child: EbTextLink(tr.links_see_page, onTap: () => openOutside(data.publicUrl!))),
        ],
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(storeLinksCtrlProvider.future),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              _CodeCard(data),
              const Gap(18),
              _Heading(tr.links_numbers, tr.links_numbers_note),
              if (data.numbers.isEmpty) _Empty(tr.links_no_numbers),
              for (final number in data.numbers)
                _ItemRow(
                  icon: number.type == 'call' ? 'call' : 'whatsapp',
                  title: number.label.ifEmpty(numberTypeName(tr, number.type)),
                  line: number.display,
                  isVisible: number.isVisible,
                  onEdit: () => showNumberSheet(context, number),
                  onVisible: (v) => ref.read(storeLinksCtrlProvider.notifier).setVisible('numbers', number.id, v),
                ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: EbTextLink(tr.links_add_number, icon: 'plus', onTap: () => showNumberSheet(context)),
              ),
              const Gap(18),
              _Heading(tr.links_pages, data.links.length > 1 ? tr.links_pages_note_drag : tr.links_pages_note),
              if (data.links.isEmpty) _Empty(tr.links_no_links),
              ReorderableListView.builder(
                shrinkWrap: true,
                primary: false,
                buildDefaultDragHandles: false,
                itemCount: data.links.length,
                proxyDecorator: (child, _, __) => Material(elevation: 3, color: EbColors.ground, child: child),
                onReorderItem: (from, to) => ref.read(storeLinksCtrlProvider.notifier).moveLink(from, to),
                itemBuilder: (context, index) {
                  final link = data.links[index];
                  return _ItemRow(
                    key: ValueKey(link.id),
                    dragIndex: data.links.length > 1 ? index : null,
                    icon: link.platform,
                    title: link.name,
                    line: link.handle,
                    isVisible: link.isVisible,
                    onEdit: () => RouteNames.storeLinkEdit.pushNamed(context, extra: link),
                    onVisible: (v) => ref.read(storeLinksCtrlProvider.notifier).setVisible('links', link.id, v),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CodeCard extends StatelessWidget {
  const _CodeCard(this.data);

  final StoreLinksData data;

  @override
  Widget build(BuildContext context) {
    final tr = TR.of(context);
    final url = data.publicUrl;
    return Material(
      color: EbColors.ivory,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => (url == null ? RouteNames.storeInformation : RouteNames.storeCode).pushNamed(context),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (url != null) ...[
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: EbColors.ground, borderRadius: BorderRadius.circular(18)),
                  child: StoreQr(url, size: 72, label: tr.links_code_title),
                ),
                const Gap(14),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(url == null ? tr.links_code_no_name : tr.links_code_ready, style: ebText(16, 28, FontWeight.w700)),
                    Text(
                      url == null
                          ? tr.links_code_no_name_note
                          : data.isPageOpen
                              ? tr.links_code_ready_note
                              : tr.links_code_wait,
                      style: ebText(14, 22, FontWeight.w400, EbColors.inkSoft),
                    ),
                  ],
                ),
              ),
              const StoreIcon('next', size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.title, this.note);

  final String title;
  final String note;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(header: true, child: Text(title, style: ebText(19, 32, FontWeight.w700))),
          Text(note, style: ebText(14, 22, FontWeight.w400, EbColors.inkSoft)),
        ],
      );
}

class _Empty extends StatelessWidget {
  const _Empty(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Text(text, textAlign: TextAlign.center, style: ebText(15, 24, FontWeight.w400, EbColors.inkSoft)),
      );
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({
    super.key,
    required this.icon,
    required this.title,
    required this.line,
    required this.isVisible,
    required this.onEdit,
    required this.onVisible,
    this.dragIndex,
  });

  final String icon;
  final String title;
  final String line;
  final bool isVisible;
  final VoidCallback onEdit;
  final Future<bool> Function(bool) onVisible;
  final int? dragIndex;

  @override
  Widget build(BuildContext context) {
    final tr = TR.of(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 68),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: EbColors.line))),
      child: Row(
        children: [
          if (dragIndex != null) ...[
            ReorderableDragStartListener(
              index: dragIndex!,
              child: Semantics(
                label: '${tr.links_move} $title',
                child: const SizedBox(width: 28, height: 44, child: Center(child: StoreIcon('drag', size: 20))),
              ),
            ),
            const Gap(10),
          ],
          StoreIconCircle(icon),
          const Gap(10),
          Expanded(child: StoreItemText(title, line)),
          IconButton(
            tooltip: '${tr.edit} $title',
            onPressed: onEdit,
            icon: const StoreIcon('edit', size: 20),
          ),
          EbSwitch(value: isVisible, label: '${tr.links_shows} $title', onChanged: onVisible),
        ],
      ),
    );
  }
}

/// The design's switch. It moves at once and goes back when saving fails.
class EbSwitch extends HookWidget {
  const EbSwitch({super.key, required this.value, required this.label, required this.onChanged});

  final bool value;
  final String label;
  final Future<bool> Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    final on = useState(value);
    final busy = useRef(false);
    useEffect(() {
      on.value = value;
      return null;
    }, [value]);

    return Semantics(
      toggled: on.value,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () async {
          if (busy.value) return;
          busy.value = true;
          HapticFeedback.selectionClick();
          final before = on.value;
          on.value = !before;
          final saved = await onChanged(!before);
          busy.value = false;
          if (!saved && context.mounted) on.value = before;
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 52,
            height: 32,
            padding: const EdgeInsets.all(3),
            alignment: on.value ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
            decoration: BoxDecoration(
              color: on.value ? EbColors.cyan : const Color(0xFFDDD8D5),
              borderRadius: BorderRadius.circular(EbRadius.pill),
            ),
            child: const SizedBox.square(
              dimension: 26,
              child: DecoratedBox(decoration: BoxDecoration(color: EbColors.ground, shape: BoxShape.circle)),
            ),
          ),
        ),
      ),
    );
  }
}

String numberTypeName(TR tr, String type) => switch (type) {
      'whatsapp' => tr.links_whatsapp,
      'call' => tr.links_calls,
      _ => tr.links_whatsapp_calls,
    };
