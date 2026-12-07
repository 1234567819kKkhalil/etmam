/// الوقت النسبي بالعربي («قبل ساعتين»، «قبل 5 دقائق»، «قبل أسبوع»، «قبل شهر»).
abstract final class TimeAgo {
  static String format(DateTime time, {DateTime? now}) {
    final diff = (now ?? DateTime.now()).difference(time);
    if (diff.inMinutes < 1) return 'الآن';
    if (diff.inHours < 1) return 'قبل ${_count(diff.inMinutes, one: 'دقيقة', two: 'دقيقتين', few: 'دقائق')}';
    if (diff.inDays < 1) return 'قبل ${_count(diff.inHours, one: 'ساعة', two: 'ساعتين', few: 'ساعات')}';
    if (diff.inDays < 7) return 'قبل ${_count(diff.inDays, one: 'يوم', two: 'يومين', few: 'أيام')}';
    if (diff.inDays < 30) return 'قبل ${_count(diff.inDays ~/ 7, one: 'أسبوع', two: 'أسبوعين', few: 'أسابيع')}';
    if (diff.inDays < 365) return 'قبل ${_count(diff.inDays ~/ 30, one: 'شهر', two: 'شهرين', few: 'أشهر')}';
    return 'قبل ${_count(diff.inDays ~/ 365, one: 'سنة', two: 'سنتين', few: 'سنوات')}';
  }

  static String _count(int n, {required String one, required String two, required String few}) => switch (n) {
    1 => one,
    2 => two,
    >= 3 && <= 10 => '$n $few',
    _ => '$n $one',
  };
}

/// العدّاد التنازلي («02:14:36») للسوم والمزادات.
extension CountdownParts on Duration {
  Duration get _clamped => isNegative ? Duration.zero : this;

  String get hh => _clamped.inHours.toString().padLeft(2, '0');
  String get mm => (_clamped.inMinutes % 60).toString().padLeft(2, '0');
  String get ss => (_clamped.inSeconds % 60).toString().padLeft(2, '0');

  String get clock => '$hh:$mm:$ss';
}
