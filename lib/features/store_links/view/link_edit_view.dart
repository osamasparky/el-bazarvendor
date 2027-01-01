import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/theme/eb_tokens.dart';

import '../controller/store_links_ctrl.dart';
import 'local/eb_page.dart';
import 'local/store_links_kit.dart';

/// V-LinkNew: add a link, or edit [link].
class LinkEditView extends HookConsumerWidget {
  const LinkEditView({super.key, this.link});

  final StoreLink? link;

  static const _examples = {
    'tiktok': 'https://www.tiktok.com/@',
    'facebook': 'https://www.facebook.com/',
    'instagram': 'https://www.instagram.com/',
    'x': 'https://x.com/',
    'youtube': 'https://www.youtube.com/@',
    'google': 'https://maps.app.goo.gl/',
    'email': 'store@example.com',
    'website': 'https://',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = TR.of(context);
    final platforms = ref.watch(storeLinksCtrlProvider.select((data) => data.valueOrNull?.platforms)) ?? const {};
    final platform = useState(link?.platform ?? 'tiktok');
    final address = useTextEditingController(text: link?.address);
    final name = useTextEditingController(text: link?.label);
    final error = useState<String?>(null);
    final saving = useState(false);
    useListenable(address);
    useListenable(name);

    final platformName = platforms[platform.value] ?? '';
    final isEmail = platform.value == 'email';

    Future<void> run(Future<bool> Function(StoreLinksCtrl ctrl) action) async {
      hideSoftKeyboard();
      saving.value = true;
      final done = await action(ref.read(storeLinksCtrlProvider.notifier));
      if (!context.mounted) return;
      saving.value = false;
      if (done) Navigator.of(context).pop();
    }

    return EbPage(
      title: link == null ? tr.links_new_link : tr.links_edit_link,
      bottom: [
        EbButton(
          tr.links_save_link,
          loading: saving.value,
          onTap: () {
            if (address.text.trim().isEmpty) {
              error.value = isEmail ? tr.links_email_empty : tr.links_link_empty;
              return;
            }
            run(
              (ctrl) => ctrl.saveLink({
                if (link != null) 'id': link!.id,
                'platform': platform.value,
                'address': address.text.trim(),
                'label': name.text.trim(),
              }),
            );
          },
        ),
        if (link != null)
          Center(
            child: EbTextLink(
              tr.links_delete_link,
              icon: 'trash',
              onTap: () async {
                if (saving.value || !await confirmDelete(context, link!.name)) return;
                await run((ctrl) => ctrl.delete('links', link!.id));
              },
            ),
          ),
      ],
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(tr.links_what_for, style: ebText(19, 32, FontWeight.w700)),
          const Gap(10),
          GridView.count(
            crossAxisCount: 4,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            shrinkWrap: true,
            primary: false,
            padding: EdgeInsets.zero,
            children: [
              for (final MapEntry(:key, :value) in platforms.entries)
                _PlatformTile(
                  platform: key,
                  name: value,
                  selected: key == platform.value,
                  onTap: () {
                    platform.value = key;
                    error.value = null;
                  },
                ),
            ],
          ),
          const Gap(18),
          EbField(
            label: switch (platform.value) {
              'email' => platformName,
              'website' => tr.links_link_site,
              _ => tr.links_link_of(platformName),
            },
            controller: address,
            hint: _examples[platform.value],
            note: isEmail ? null : tr.links_link_note,
            isLtr: true,
            keyboard: isEmail ? TextInputType.emailAddress : TextInputType.url,
            maxLength: 500,
            error: error.value,
            onChanged: (_) => error.value = null,
          ),
          const Gap(18),
          EbField(label: tr.links_name, controller: name, hint: platformName, maxLength: 40),
          const Gap(18),
          Text(tr.links_preview, style: ebText(19, 32, FontWeight.w700)),
          const Gap(8),
          StoreLinkRow(
            platform: platform.value,
            name: name.text.trim().ifEmpty(platformName),
            handle: _previewHandle(address.text.trim().ifEmpty(_examples[platform.value]!)),
          ),
        ],
      ),
    );
  }

  /// Only a preview: the server decides the line shoppers see.
  static String _previewHandle(String address) {
    final short = address.replaceFirst(RegExp(r'^https?://(www\.)?'), '').split('?').first;
    final at = RegExp(r'@[^/]+$').firstMatch(short.replaceFirst(RegExp(r'/$'), ''));
    return short.contains('/') && at != null ? at[0]! : short;
  }
}

class _PlatformTile extends StatelessWidget {
  const _PlatformTile({required this.platform, required this.name, required this.selected, required this.onTap});

  final String platform;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? EbColors.cyanWash : EbColors.ground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: selected
                ? const BorderSide(color: EbColors.cyan, width: 2)
                : const BorderSide(color: Color(0xFFDDD8D5)),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                StoreIcon(platform, size: 24),
                FittedBox(fit: BoxFit.scaleDown, child: Text(name, style: ebText(13, 20, FontWeight.w600))),
              ],
            ),
          ),
        ),
      );
}
