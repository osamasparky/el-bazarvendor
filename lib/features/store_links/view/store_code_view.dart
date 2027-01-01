import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:zeina_seller/features/seller_info/controller/seller_info_ctrl.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/theme/eb_tokens.dart';

import '../controller/store_links_ctrl.dart';
import 'local/eb_page.dart';
import 'local/store_links_kit.dart';

/// V-LinksQR: the store's code. Share, save, print.
class StoreCodeView extends HookConsumerWidget {
  const StoreCodeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = TR.of(context);
    final linksData = ref.watch(storeLinksCtrlProvider);
    final storeName = ref.watch(sellerCtrlProvider.select((data) => data.valueOrNull?.shop.name)) ?? '';
    final busy = useState<String?>(null);
    final url = linksData.valueOrNull?.publicUrl;

    if (url == null) {
      return EbPage(
        title: tr.links_code_title,
        child: linksData.hasError
            ? ErrorView(linksData.error!, linksData.stackTrace, invalidate: storeLinksCtrlProvider)
            : const Loader(),
      );
    }

    Future<void> withPoster(String action, Future<void> Function(Uint8List png) use) async {
      if (busy.value != null) return;
      busy.value = action;
      try {
        await use(await storePosterPng(url: url, name: storeName, line: tr.links_scan));
      } catch (e, st) {
        Logger.ex(e, st);
        Toaster.showError(tr.something_went_wrong_msg);
      } finally {
        if (context.mounted) busy.value = null;
      }
    }

    final isOpen = linksData.valueOrNull?.isPageOpen ?? false;
    return EbPage(
      title: tr.links_code_title,
      bottom: [
        Builder(
          builder: (context) => EbButton(
            tr.links_share_page,
            icon: 'share',
            onTap: () {
              // iPad needs the place the share window points to.
              final box = context.findRenderObject() as RenderBox?;
              SharePlus.instance.share(
                ShareParams(
                  uri: Uri.parse(url),
                  sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
                ),
              );
            },
          ),
        ),
        if (isOpen) Center(child: EbTextLink(tr.links_see_page, onTap: () => openOutside(url))),
      ],
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          if (!isOpen) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: EbColors.statusWait,
                borderRadius: BorderRadius.circular(EbRadius.md),
              ),
              child: Text(tr.links_code_wait, style: ebText(14, 22)),
            ),
            const Gap(14),
          ],
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            decoration: BoxDecoration(color: EbColors.cyan, borderRadius: BorderRadius.circular(28)),
            child: Column(
              spacing: 14,
              children: [
                Text(storeName, textAlign: TextAlign.center, style: ebText(20, 32, FontWeight.w700)),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(color: EbColors.ground, borderRadius: BorderRadius.circular(24)),
                  child: StoreQr(url, size: 208, label: tr.links_code_title),
                ),
                Text(tr.links_scan, textAlign: TextAlign.center, style: ebText(16, 26, FontWeight.w700)),
                Container(
                  width: 76,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(color: EbColors.ground, borderRadius: BorderRadius.circular(16)),
                  child: Image.asset('assets/png/el_bazar_logo.png', semanticLabel: 'El-Bazar'),
                ),
              ],
            ),
          ),
          const Gap(18),
          StoreUrlField(url: url, copyLabel: tr.links_copy, onCopied: () => Toaster.showSuccess(tr.links_copied)),
          const Gap(18),
          Row(
            children: [
              Expanded(
                child: EbButton(
                  tr.links_save_picture,
                  icon: 'download',
                  kind: EbButtonKind.outline,
                  loading: busy.value == 'save',
                  onTap: () => withPoster('save', (png) async {
                    await savePosterToPhotos(png, url)
                        ? Toaster.showSuccess(tr.links_picture_saved)
                        : Toaster.showError(tr.links_picture_not_saved);
                  }),
                ),
              ),
              const Gap(10),
              Expanded(
                child: EbButton(
                  tr.links_print,
                  icon: 'print',
                  kind: EbButtonKind.outline,
                  loading: busy.value == 'print',
                  onTap: () => withPoster('print', (png) async {
                    final document = pw.Document()
                      ..addPage(
                        pw.Page(
                          pageFormat: PdfPageFormat.a4,
                          margin: const pw.EdgeInsets.all(36),
                          build: (_) => pw.Center(child: pw.Image(pw.MemoryImage(png))),
                        ),
                      );
                    final bytes = await document.save();
                    await Printing.layoutPdf(name: 'el-bazar-code', onLayout: (_) => bytes);
                  }),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
