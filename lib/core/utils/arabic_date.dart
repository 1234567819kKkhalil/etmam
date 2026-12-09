/// تواريخ بالعربي بأرقام إنجليزية مثل فيجما («4 نوفمبر 2026»).
abstract final class ArabicDate {
  static const List<String> _months = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  static const List<String> _weekdays = ['الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];

  /// «20 نوفمبر» (بدون السنة).
  static String dayMonth(DateTime date) => '${date.day} ${_months[date.month - 1]}';

  /// «ديسمبر 2026» (عنوان التقويم).
  static String monthYear(DateTime date) => '${_months[date.month - 1]} ${date.year}';

  /// «الثلاثاء».
  static String weekday(DateTime date) => _weekdays[date.weekday - 1];

  static String long(DateTime date) => '${date.day} ${_months[date.month - 1]} ${date.year}';

  /// اليوم برقمين مثل التراخيص بفيجما («03 فبراير 2027»).
  static String padded(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')} ${_months[date.month - 1]} ${date.year}';

  /// تاريخ ووقت النشر («23 نوفمبر 2026 · 4:30 م»).
  static String withTime(DateTime date) => '${long(date)} · ${time(date)}';

  /// «4:30 م» / «9:05 ص».
  static String time(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute ${date.hour < 12 ? 'ص' : 'م'}';
  }
}
