import 'package:zeina_seller/models/_misc/pagination.dart';
import 'package:zeina_seller/models/base/base_response.dart';
import 'package:zeina_seller/models/campaign/campaign_model.dart';

import '../../../models/base/repo.dart';

class CampaignRepo extends Repo {
  FutureResponse<PagedItem<CampaignModel>> getCampaignList(
      [String? url]) async {
    final data = await rdb.getCampaign(url);
    return data;
  }
}
