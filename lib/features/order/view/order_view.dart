import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/features/order/controller/order_ctrl.dart';
import 'package:zeina_seller/features/settings/controller/settings_ctrl.dart';
import 'package:zeina_seller/main.export.dart';

import 'local/physical_order_tab.dart';

class OrderView extends HookConsumerWidget {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final initTab = context.queryParams.parseInt('tab');
    final subTab = context.queryParams.parseInt('sub');
    final showDigital = ref.watch(
            localSettingsProvider.select((s) => s?.config.digitalProducts)) ??
        false;
    final tabController = useTabController(
      initialLength: showDigital ? 2 : 1,
      initialIndex: showDigital ? initTab : 0,
      keys: [showDigital],
    );

    final orderCtrl = useCallback(
      () => ref.read(physicalOrderCtrlProvider('').notifier),
    );
    final digitalCtrl = useCallback(
      () => ref.read(digitalOrderCtrlProvider.notifier),
    );
    final searchCtrl = useTextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          TR.of(context).manage_order,
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(
              showDigital ? 40 + kToolbarHeight : kToolbarHeight),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: TextField(
                  controller: searchCtrl,
                  decoration: InputDecoration(
                    hintText: TR.of(context).search_via_order_id_customer_name,
                    suffixIcon: IconButton(
                      onPressed: () {
                        searchCtrl.clear();
                        if (tabController.index == 0) {
                          orderCtrl().reload();
                        } else {
                          digitalCtrl().reload();
                        }
                      },
                      icon: const Icon(Icons.clear_rounded),
                    ),
                  ),
                  onChanged: (value) {
                    if (tabController.index == 0) {
                      orderCtrl().search(value);
                    } else {
                      digitalCtrl().search(value);
                    }
                  },
                ),
              ),
              if (showDigital)
                TabBar(
                  controller: tabController,
                  labelColor: context.colors.onSurface,
                  unselectedLabelColor:
                      context.colors.onSurface.withOpacity(.6),
                  dividerColor: context.colors.onSecondaryContainer,
                  indicatorColor: context.colors.onSurface,
                  tabs: [
                    Tab(text: TR.of(context).physical_order),
                    Tab(text: TR.of(context).digital_order),
                  ],
                ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          PhysicalOrderTab(tabIndex: subTab),
          if (showDigital) const OrderListView(tab: 'digital'),
        ],
      ),
    );
  }
}
