import 'package:flutter/foundation.dart';
import 'package:zeina_seller/main.export.dart';

abstract class Repo {
  @protected
  final ldb = locate<LocalDB>();

  @protected
  final rdb = locate<RemoteDB>();
}
