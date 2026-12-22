import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/features/product/view/local/product_grid_view.dart';
import 'package:zeina_seller/main.export.dart';

import 'local/product_card.dart';

class InHouseProductList extends ConsumerWidget {
  const InHouseProductList({super.key});

  final status = const ['all', 'trashed', 'refuse'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          ButtonsTabBar(
            backgroundColor: context.colors.primary,
            unselectedBackgroundColor:
                context.colors.onSurface.withOpacity(.05),
            unselectedLabelStyle: TextStyle(color: context.colors.onSurface),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            tabs: [
              ...status.map(
                (e) => Tab(text: "${e.titleCaseSingle} Product"),
              ),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ...status.map(
                  (e) {
                    final parsed = e == 'all' ? null : e;
                    return ProductGridView(
                      status: parsed,
                      isDigital: false,
                      childBuilder: (product) => ProductCard(
                        product: product,
                        permanentDelete: e == 'trashed',
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
