import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:flutter/material.dart';

/// مكان القصص والبانر والسوم وقت التحميل (نفس المقاسات عشان الصفحة ما تنط).
class HomeFeedSkeleton extends StatelessWidget {
  const HomeFeedSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 98,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsetsDirectional.only(start: 16, top: 4),
            itemCount: 6,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (_, _) => const Column(
              children: [
                EtmamSkeleton(width: 68, height: 68, shape: BoxShape.circle),
                SizedBox(height: 6),
                EtmamSkeleton(width: 44, height: 9, radius: 4),
              ],
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(24, 2, 24, 0),
          child: EtmamSkeleton(height: 150, radius: 24),
        ),
        const SizedBox(height: 28),
      ],
    );
  }
}

/// كروت «سوم ينتهي قريباً» وقت التحميل.
class AuctionsSkeleton extends StatelessWidget {
  const AuctionsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 245,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 2, 24, 16),
        itemCount: 2,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (_, _) => const EtmamSkeleton(width: 250, radius: 22),
      ),
    );
  }
}

/// كرت إعلان وقت التحميل (167×250).
class ListingCardSkeleton extends StatelessWidget {
  const ListingCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EtmamSkeleton(height: 168),
        SizedBox(height: 12),
        EtmamSkeleton(width: 120, height: 12, radius: 6),
        SizedBox(height: 10),
        EtmamSkeleton(width: 80, height: 12, radius: 6),
        SizedBox(height: 6),
        EtmamSkeleton(width: 56, height: 9, radius: 4),
      ],
    );
  }
}
