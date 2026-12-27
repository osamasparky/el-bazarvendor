import 'package:animated_segmented_tab_control/animated_segmented_tab_control.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/features/settings/controller/settings_ctrl.dart';
import 'package:zeina_seller/features/support_ticket/view/ticket_list.dart';
import 'package:zeina_seller/main.export.dart';

import 'customer_chat_list_view.dart';
import 'local/chat_view_appbar.dart';

class MessagesTabView extends ConsumerWidget {
  const MessagesTabView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = context.queryParams.parseInt('tab');
    final chatInApp = ref.watch(localSettingsProvider.select((v) => v?.config.customerChatInApp)) ?? true;

    // Customer chat is turned off or moved to WhatsApp in the admin panel: only admin support is left.
    if (!chatInApp) {
      return const Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(double.infinity, 60),
          child: ChatViewAppbar(),
        ),
        body: SafeArea(child: TicketListView()),
      );
    }

    return DefaultTabController(
      length: 2,
      initialIndex: tab,
      child: Scaffold(
        appBar: const PreferredSize(
          preferredSize: Size(double.infinity, 60),
          child: ChatViewAppbar(),
        ),
        body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: Insets.padH.copyWith(top: 10),
                child: SegmentedTabControl(
                  tabTextColor: context.colors.onSurface,
                  selectedTabTextColor: context.colors.onPrimary,
                  squeezeIntensity: 2,
                  height: 45,
                  tabPadding: const EdgeInsets.symmetric(horizontal: 8),
                  tabs: [
                    SegmentTab(
                      label: TR.current.customer_label,
                      color: context.colors.primary,
                    ),
                    SegmentTab(
                      label: TR.current.admin_label,
                      color: context.colors.primary,
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 65),
                child: TabBarView(
                  physics: BouncingScrollPhysics(),
                  children: [
                    CustomerChatListView(),
                    TicketListView(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
