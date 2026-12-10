import 'package:equatable/equatable.dart';
import 'package:etmam/features/home/domain/entities/auction_preview.dart';
import 'package:etmam/features/home/domain/entities/promo.dart';
import 'package:etmam/features/home/domain/entities/story.dart';

/// كل اللي بتحتاجه الرئيسية بطلب واحد (ما عدا «كل المشاريع» لأنها بفلاتر وصفحات).
class HomeFeed extends Equatable {
  const HomeFeed({
    required this.stories,
    required this.promos,
    required this.auctions,
    this.userName,
    this.accountType,
    this.myStoryAvatarUrl,
    this.hasUnreadNotifications = false,
    this.unreadMessages = 0,
    this.endingSoonCount = 0,
    this.endingSoonAt,
  });

  /// null للزائر («أهلاً فيك»).
  final String? userName;

  /// نوع الحساب (`AccountType.apiValue`) اللي بيطلع تحت الترحيب. null للزائر.
  final String? accountType;
  final String? myStoryAvatarUrl;
  final bool hasUnreadNotifications;
  final int unreadMessages;
  final List<StoryGroup> stories;
  final List<Promo> promos;

  /// «سوم ينتهي قريباً».
  final List<AuctionPreview> auctions;

  /// بانر «3 مزادات تنتهي خلال ساعة!» والعدّاد لأقرب واحد.
  final int endingSoonCount;
  final DateTime? endingSoonAt;

  HomeFeed copyWith({List<StoryGroup>? stories}) => HomeFeed(
    stories: stories ?? this.stories,
    promos: promos,
    auctions: auctions,
    userName: userName,
    accountType: accountType,
    myStoryAvatarUrl: myStoryAvatarUrl,
    hasUnreadNotifications: hasUnreadNotifications,
    unreadMessages: unreadMessages,
    endingSoonCount: endingSoonCount,
    endingSoonAt: endingSoonAt,
  );

  @override
  List<Object?> get props => [
    userName,
    accountType,
    myStoryAvatarUrl,
    hasUnreadNotifications,
    unreadMessages,
    stories,
    promos,
    auctions,
    endingSoonCount,
    endingSoonAt,
  ];
}
