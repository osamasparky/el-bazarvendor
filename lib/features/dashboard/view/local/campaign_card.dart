import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';

class CampaignCard extends StatelessWidget {
  const CampaignCard({
    super.key,
    required this.campaign,
  });
  final CampaignModel campaign;
  @override
  Widget build(BuildContext context) {
    final DateTime time = DateTime.now();

    return ClipRRect(
      borderRadius: Corners.medBorder,
      child: Stack(
        children: [
          ShadowContainer(
            child: HostedImage(
              campaign.image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 10,
            left: 10,
            child: SizedBox(
              width: context.width / 2.2,
              child: Text(
                campaign.name,
                style: context.textTheme.titleLarge!.copyWith(
                  color: context.colors.onPrimary,
                  // fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 10,
            child: Container(
              decoration: BoxDecoration(
                color: context.colors.onPrimaryContainer,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                child: Text(
                  campaign.discountType == 'percentage'
                      ? TR.current.campaign_upto(campaign.discount)
                      : TR.current.campaign_flat(campaign.discount.formate()),
                  style: context.textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 10,
            top: 10,
            child: TimerCountdown(
              color: context.colors.onPrimaryContainer,
              duration: time.timeZoneOffset,
            ),
          ),
        ],
      ),
    );
  }
}
