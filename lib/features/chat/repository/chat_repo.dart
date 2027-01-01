import 'dart:io';

import 'package:dio/dio.dart';
import 'package:zeina_seller/main.export.dart';

class ChatRepo extends Repo {
  FutureResponse<List<Customer>> fetchChatList() async {
    final data = await rdb.fetchChatList();
    return data;
  }

  FutureResponse<CustomerMessageData> fetchMessage(String id) async {
    final data = await rdb.fetchChatMessage(id);
    return data;
  }

  FutureResponse<String> reportCustomer(String id, String reason, String details) =>
      rdb.postCustomerSafety(Endpoints.customerReport, {'customer_id': id, 'reason': reason, 'details': details});

  FutureResponse<String> setBlocked(String id, bool blocked) => rdb.postCustomerSafety(
        blocked ? Endpoints.customerBlock : Endpoints.customerUnblock,
        {'customer_id': id},
      );

  FutureResponse<PagedItem<CustomerMessage>> loadMoreFromUrl(String url) async {
    final data =
        await rdb.pagedItemFromUrl(url, 'messages', CustomerMessage.fromMap);
    return data;
  }

  FutureResponse<String> sendReply({
    required String id,
    required String msg,
    List<File> files = const [],
  }) async {
    final partFiles = <MultipartFile>[];

    for (var file in files) {
      partFiles.add(
        await MultipartFile.fromFile(
          file.path,
          filename: file.path.split('/').last,
        ),
      );
    }

    final formData = {'customer_id': id, 'message': msg, 'files': partFiles};

    final data = await rdb.sendChatMessage(formData);
    return data;
  }
}
