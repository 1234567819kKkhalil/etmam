import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';

/// إشعارات وهمية بنفس محتوى فيجما (NT01–NT02) لحد ما يجهز الـ API.
/// القراءة («تحديد الكل كمقروء» أو فتح إشعار) بتنحفظ هون طول ما التطبيق شغّال.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class NotificationsFakeDataSource implements NotificationsRemoteDataSource {
  NotificationsFakeDataSource({DateTime Function()? clock, this._latency = const Duration(milliseconds: 450)})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  final Duration _latency;

  late final List<AppNotification> _items = _seed();

  Future<void> _wait() => Future<void>.delayed(_latency);

  @override
  Future<NotificationsFeed> getNotifications({NotificationCategory category = NotificationCategory.all}) async {
    await _wait();
    final items = category == NotificationCategory.all
        ? _items
        : _items.where((item) => item.category == category).toList();
    final unread = _items.where((item) => !item.read);
    return NotificationsFeed(
      items: List.unmodifiable(items),
      unreadCounts: {
        for (final tab in NotificationCategory.values)
          tab: tab == NotificationCategory.all ? unread.length : unread.where((item) => item.category == tab).length,
      },
    );
  }

  @override
  Future<void> markRead(String id) async {
    await Future<void>.delayed(_latency ~/ 3);
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) _items[index] = _items[index].copyWith(read: true);
  }

  @override
  Future<void> markAllRead() async {
    await _wait();
    for (var i = 0; i < _items.length; i++) {
      _items[i] = _items[i].copyWith(read: true);
    }
  }

  // ---------------------------------------------------------------------------
  // بيانات فيجما (الأحدث أول)
  // ---------------------------------------------------------------------------

  List<AppNotification> _seed() {
    final now = _clock();
    final yesterday = DateTime(now.year, now.month, now.day).subtract(const Duration(hours: 4));
    DateTime ago({int minutes = 0, int hours = 0}) => now.subtract(Duration(minutes: minutes, hours: hours));
    return [
      AppNotification(
        id: 'n-1',
        type: NotificationType.outbid,
        title: 'حدا سام أعلى منك!',
        body: 'سعود ع. سام 455,000 ر.س على «مطعم مشويات جاهز للبيع»، وصرت مش الأعلى.',
        createdAt: now,
        target: const NotificationTarget(
          listingId: 'p-5732',
          listingKind: ListingKind.auction,
          listingTitle: 'مطعم مشويات جاهز للبيع',
        ),
      ),
      AppNotification(
        id: 'n-2',
        type: NotificationType.auctionEnding,
        title: 'باقي ساعتين على نهاية السوم',
        body: 'السوم اللي قدمت عليه «مقهى قهوة مختصة» بخلص الساعة 6:00 م.',
        createdAt: ago(minutes: 10),
        target: const NotificationTarget(
          listingId: 'p-5745',
          listingKind: ListingKind.auction,
          listingTitle: 'مقهى قهوة مختصة',
        ),
      ),
      AppNotification(
        id: 'n-3',
        type: NotificationType.message,
        title: 'أبو فيصل أرسلك رسالة',
        body: '«أكيد، بتقدر تعاين بكرة الساعة 5 العصر 👍»',
        createdAt: ago(minutes: 25),
        actorName: 'أبو فيصل',
        actorAvatarUrl: DemoImages.avatarSaeed,
        target: const NotificationTarget(userId: 'u-501'),
      ),
      AppNotification(
        id: 'n-4',
        type: NotificationType.newListing,
        title: 'سارة القحطاني نزّلت مشروع جديد',
        body: '«صالون كوافير نساء جاهز للبيع» · 320,000 ر.س',
        createdAt: ago(hours: 1),
        actorName: 'سارة القحطاني',
        actorAvatarUrl: DemoImages.financierSara,
        target: const NotificationTarget(
          listingId: 'p-5761',
          listingKind: ListingKind.sale,
          listingTitle: 'صالون كوافير نساء جاهز للبيع',
          userId: 'u-503',
        ),
      ),
      AppNotification(
        id: 'n-5',
        type: NotificationType.newBid,
        title: 'سوم جديد على مشروع سمت عليه',
        body: 'مزايد 4821 سام 12,800 د.ك على «صالون كوافير رجال».',
        createdAt: ago(hours: 2),
        target: const NotificationTarget(
          listingId: 'p-5768',
          listingKind: ListingKind.auction,
          listingTitle: 'صالون كوافير رجال',
        ),
      ),
      AppNotification(
        id: 'n-6',
        type: NotificationType.leadingBid,
        title: 'سومك هو الأعلى حالياً 👏',
        body: 'على «شاليه فاخر مع مسبح» · 1,350,000 ر.س',
        createdAt: ago(hours: 3),
        read: true,
        target: const NotificationTarget(
          listingId: 'p-5774',
          listingKind: ListingKind.auction,
          listingTitle: 'شاليه فاخر مع مسبح',
        ),
      ),
      AppNotification(
        id: 'n-7',
        type: NotificationType.auctionWon,
        title: 'مبروك! رسى السوم عليك 🎉',
        body: 'فزت بسوم «محل عطور بمول الأفنيوز» بسعر 18,500 د.ك. تواصل مع البائع لإتمام الصفقة.',
        createdAt: yesterday,
        read: true,
        target: const NotificationTarget(
          listingId: 'p-5790',
          listingKind: ListingKind.auction,
          listingTitle: 'محل عطور بمول الأفنيوز',
          userId: 'u-501',
        ),
      ),
      AppNotification(
        id: 'n-8',
        type: NotificationType.newFollower,
        title: 'فهد العتيبي بلّش يتابعك',
        body: 'صار يشوف إعلاناتك أول بأول.',
        createdAt: yesterday.subtract(const Duration(minutes: 40)),
        read: true,
        actorName: 'فهد العتيبي',
        actorAvatarUrl: DemoImages.avatarFahad,
        target: const NotificationTarget(userId: 'u-507'),
      ),
      AppNotification(
        id: 'n-9',
        type: NotificationType.auctionEnded,
        title: 'انتهى السوم',
        body: 'انتهى سوم «مصنع تعبئة مياه»، والسوم رسى على مزايد ثاني بسعر 7,600,000 ر.س.',
        createdAt: yesterday.subtract(const Duration(hours: 1)),
        read: true,
        target: const NotificationTarget(
          listingId: 'p-5782',
          listingKind: ListingKind.auction,
          listingTitle: 'مصنع تعبئة مياه',
        ),
      ),
      AppNotification(
        id: 'n-10',
        type: NotificationType.auctionStarted,
        title: 'بدأ سوم على مشروع بتتابعه',
        body: '«مطبخ مركزي جاهز للبيع» · سعر الافتتاح 790,000 ر.س',
        createdAt: yesterday.subtract(const Duration(hours: 2)),
        read: true,
        target: const NotificationTarget(
          listingId: 'p-5795',
          listingKind: ListingKind.auction,
          listingTitle: 'مطبخ مركزي جاهز للبيع',
        ),
      ),
      AppNotification(
        id: 'n-11',
        type: NotificationType.blocked,
        title: 'مستخدم حظرك',
        body: 'ما بتقدر تراسل أو تشوف إعلانات هالمستخدم بعد الآن.',
        createdAt: yesterday.subtract(const Duration(hours: 3)),
        read: true,
      ),
      AppNotification(
        id: 'n-12',
        type: NotificationType.account,
        title: 'تم توثيق حسابك ✅',
        body: 'صار عندك شارة «معلن موثّق» وبتطلع إعلاناتك أول.',
        createdAt: now.subtract(const Duration(days: 4)),
        read: true,
      ),
    ];
  }
}
