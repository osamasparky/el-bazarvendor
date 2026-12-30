import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

import '../controller/chat_ctrl.dart';
import 'customer_chat_card.dart';
import 'local/empty_messages.dart';

class CustomerChatListView extends ConsumerWidget {
  const CustomerChatListView({super.key, this.showAppBar = false});

  /// On when the list is a page of its own, not a tab inside the messages page.
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatData = ref.watch(chatCtrlProvider);

    return Scaffold(
      appBar: showAppBar ? AppBar(title: Text(TR.of(context).chat)) : null,
      body: Padding(
        padding: Insets.padH,
        child: chatData.when(
          loading: () => Loader.list(5, 80),
          error: (e, s) => ErrorView(e, s, invalidate: chatCtrlProvider),
          data: (chats) => RefreshIndicator(
            onRefresh: () async => ref.invalidate(chatCtrlProvider),
            child: chats.isEmpty
                ? EmptyMessages(
                    icon: Icons.forum_outlined,
                    title: TR.of(context).chat_empty_title,
                    body: TR.of(context).chat_empty_body,
                  )
                : ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: chats.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: CustomerChatCard(customer: chats[index]),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
