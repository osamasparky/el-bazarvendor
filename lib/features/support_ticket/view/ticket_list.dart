import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/features/chat/view/local/empty_messages.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/routes/go_route_name.dart';

import '../controller/ticket_ctrl.dart';
import 'local/local.dart';

class TicketListView extends HookConsumerWidget {
  const TicketListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketList = ref.watch(ticketListCtrlProvider);
    final ticketListCtrl =
        useCallback(() => ref.read(ticketListCtrlProvider.notifier));
    return Scaffold(
      appBar: AppBar(
        title: Text(TR.of(context).support_ticket),
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () => RouteNames.createTicket.pushNamed(context),
            child: Text(
              '+ ${TR.of(context).create_ticket}',
            ),
          ),
        ],
      ),
      body: ticketList.when(
        error: (error, stackTrace) => ErrorView(
          error,
          stackTrace,
          invalidate: ticketListCtrlProvider,
        ),
        loading: () => ListView.builder(
          itemCount: 7,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 5.0),
            child: KShimmer.card(
              height: 100,
            ),
          ),
        ),
        data: (ticketList) => RefreshIndicator(
          onRefresh: () async => ref.invalidate(ticketListCtrlProvider),
          child: ticketList.listData.isEmpty
              ? EmptyMessages(
                  icon: Icons.support_agent_rounded,
                  title: TR.of(context).tickets_empty_title,
                  body: TR.of(context).tickets_empty_body,
                  action: FilledButton(
                    onPressed: () =>
                        RouteNames.createTicket.pushNamed(context),
                    child: Text(TR.of(context).create_ticket),
                  ),
                )
              : ListViewWithFooter(
            itemCount: ticketList.length,
            pagination: ticketList.pagination,
            onNext: (url) => ticketListCtrl().listByUrl(url),
            onPrevious: (url) => ticketListCtrl().listByUrl(url),
            itemBuilder: (context, index) => TicketListCard(
              ticket: ticketList[index],
            ),
          ),
        ),
      ),
    );
  }
}
