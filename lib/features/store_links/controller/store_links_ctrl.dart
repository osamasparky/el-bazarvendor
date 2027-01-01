import 'dart:async';

import 'package:zeina_seller/main.export.dart';

import '../repository/store_links_repo.dart';

final storeLinksCtrlProvider =
    AutoDisposeAsyncNotifierProvider<StoreLinksCtrl, StoreLinksData>(StoreLinksCtrl.new);

class StoreLinksCtrl extends AutoDisposeAsyncNotifier<StoreLinksData> {
  final _repo = locate<StoreLinksRepo>();

  @override
  FutureOr<StoreLinksData> build() async {
    final data = await _repo.fetch();
    return data.fold((l) => l.toFError(), (r) => r.data);
  }

  Future<bool> saveNumber(QMap body) => _send('numbers/save', body);

  Future<bool> saveLink(QMap body) => _send('links/save', body);

  /// [kind] is numbers or links.
  Future<bool> setVisible(String kind, int id, bool visible) =>
      _send('$kind/visibility', {'id': id, 'is_visible': visible ? 1 : 0});

  Future<bool> delete(String kind, int id) => _send('$kind/delete', {'id': id});

  Future<void> moveLink(int from, int to) async {
    final before = await future;
    final links = [...before.links];
    links.insert(to, links.removeAt(from));
    // The row stays where it was dropped; the old order comes back if saving fails.
    state = AsyncData(before.withLinks(links));
    final saved = await _send('links/reorder', {'ids': [for (final link in links) link.id]});
    if (!saved) state = AsyncData(before);
  }

  Future<bool> _send(String path, QMap body) async {
    final link = ref.keepAlive();
    final data = await _repo.send(path, body);
    data.fold((l) => Toaster.showError(l), (r) => state = AsyncData(r.data));
    link.close();
    return data.isRight();
  }
}
