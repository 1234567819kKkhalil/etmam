import 'dart:async';

import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/home/domain/repositories/home_repository.dart';
import 'package:etmam/features/home/presentation/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// الرئيسية: الفيد (قصص، بانرات، سوم) و«كل المشاريع» بفلاترها.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository, this._session) : super(HomeState(country: _session.country));

  final HomeRepository _repository;
  final SessionManager _session;

  /// رقم آخر طلب لـ«كل المشاريع»، عشان ردّ قديم (فلتر قبل) ما يغطّي على الجديد.
  int _listingsRequest = 0;

  Future<void> load() async {
    emit(state.copyWith(feedStatus: state.feed == null ? LoadStatus.loading : null));
    await Future.wait([_loadFeed(), _loadListings()]);
  }

  Future<void> refresh() => Future.wait([_loadFeed(), _loadListings()]);

  // ---------- الفلاتر ----------

  /// الضغط على نفس الشيب مرة تانية بيرجع «الكل».
  Future<void> selectKind(ListingKind? kind) {
    final next = kind == state.kind ? null : kind;
    emit(state.copyWith(kind: () => next));
    return _loadListings();
  }

  Future<void> setPriceCap(PriceCap? cap) {
    if (cap == state.priceCap) return Future.value();
    emit(state.copyWith(priceCap: () => cap));
    return _loadListings();
  }

  /// «امسح الفلاتر» لما ما يطلع ولا إعلان.
  Future<void> clearFilters() {
    emit(state.copyWith(kind: () => null, priceCap: () => null));
    return _loadListings();
  }

  /// مفتاح الدولة بالهيدر: بيحفظها بالجلسة وبيعيد تحميل كل إشي بعملتها.
  Future<void> changeCountry(Country country) async {
    if (country == state.country) return;
    await _session.setCountry(country);
    // سقف السعر بعملة الدولة القديمة ما إله معنى هلّق
    emit(state.copyWith(country: country, priceCap: () => null, feedStatus: LoadStatus.loading));
    await refresh();
  }

  // ---------- القصص ----------

  void markStoriesSeen(Iterable<String> groupIds) {
    final feed = state.feed;
    final ids = groupIds.toSet();
    if (feed == null || ids.isEmpty) return;
    final marked = feed.stories.map((group) => ids.contains(group.id) ? group.copyWith(seen: true) : group);
    // اللي ما شافها بتضل بالأول، والمشافة بتتأخر للآخر (مثل إنستغرام)
    final stories = [...marked.where((group) => !group.seen), ...marked.where((group) => group.seen)];
    emit(state.copyWith(feed: feed.copyWith(stories: stories)));
  }

  // ---------------------------------------------------------------------------

  Future<void> _loadFeed() async {
    // البانرات حسب جنسية المستخدم (سعودي ← بانرات السعودية)، والزائر حسب الدولة المختارة
    final result = await _repository.getFeed(country: state.country, nationality: _session.nationality);
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          // إذا عنا فيد قديم بنخليه ظاهر وبنطلّع رسالة بس
          feedStatus: state.feed == null ? LoadStatus.failure : LoadStatus.ready,
          errorMessage: failure.message,
        ),
      ),
      (feed) => emit(state.copyWith(feedStatus: LoadStatus.ready, feed: feed)),
    );
  }

  Future<void> _loadListings() async {
    final request = ++_listingsRequest;
    emit(state.copyWith(listingsStatus: LoadStatus.loading));
    final result = await _repository.getListings(state.query);
    if (isClosed || request != _listingsRequest) return;
    result.fold(
      (failure) => emit(state.copyWith(listingsStatus: LoadStatus.failure, errorMessage: failure.message)),
      (page) => emit(
        state.copyWith(listingsStatus: LoadStatus.ready, listings: page.items, hasMoreListings: page.hasMore),
      ),
    );
  }
}
