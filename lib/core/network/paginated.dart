import 'package:equatable/equatable.dart';

/// قائمة مقسّمة صفحات (المشاريع، المزادات، الإشعارات...).
/// بتتوقع من السيرفر: { "data": [...], "meta": { "current_page": 1, "last_page": 5, "total": 48 } }
class Paginated<T> extends Equatable {
  const Paginated({required this.items, required this.page, required this.hasMore, this.total});

  factory Paginated.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic> item) fromItem,
  ) {
    final data = (json['data'] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>();
    final meta = json['meta'] as Map<String, dynamic>? ?? const <String, dynamic>{};
    final page = meta['current_page'] as int? ?? 1;
    final lastPage = meta['last_page'] as int? ?? page;
    return Paginated<T>(
      items: data.map(fromItem).toList(),
      page: page,
      hasMore: page < lastPage,
      total: meta['total'] as int?,
    );
  }

  final List<T> items;
  final int page;
  final bool hasMore;

  /// العدد الكلي («24 ممول متاح») إذا السيرفر بعته.
  final int? total;

  @override
  List<Object?> get props => [items, page, hasMore, total];
}
