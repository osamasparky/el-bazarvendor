import 'package:zeina_seller/main.export.dart';

import '../view/local/store_links_kit.dart';

/// Everything on the seller's links page. Every answer of the server carries all of it.
class StoreLinksData {
  const StoreLinksData({
    required this.publicUrl,
    required this.isPageOpen,
    required this.numbers,
    required this.links,
    required this.platforms,
  });

  factory StoreLinksData.fromMap(QMap map) => StoreLinksData(
        publicUrl: map['public_url'] as String?,
        isPageOpen: map['is_page_open'] == true,
        numbers: storeItems(map['numbers'], StoreNumber.fromMap),
        links: storeItems(map['links'], StoreLink.fromMap),
        platforms: {
          for (final platform in map['platforms'] as List? ?? []) '${platform['key']}': '${platform['name']}',
        },
      );

  /// Null until the shop has a name. Never build it in the app.
  final String? publicUrl;
  final bool isPageOpen;
  final List<StoreNumber> numbers;
  final List<StoreLink> links;

  /// key: name to show
  final Map<String, String> platforms;

  StoreLinksData withLinks(List<StoreLink> links) => StoreLinksData(
        publicUrl: publicUrl,
        isPageOpen: isPageOpen,
        numbers: numbers,
        links: links,
        platforms: platforms,
      );
}

class StoreLinksRepo extends Repo {
  FutureResponse<StoreLinksData> fetch() => rdb.storeLinks();

  /// [path] is under /store-links: numbers/save, links/reorder...
  FutureResponse<StoreLinksData> send(String path, QMap body) => rdb.storeLinks(path, body);
}
