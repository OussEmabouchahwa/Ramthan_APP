// Small helpers to turn times into text. Used by home and prayer pages.

/// 2 digits: 5 → "05".
String twoDigits(int n) => n.toString().padLeft(2, '0');

/// Thousands separator: 3196 → "3,196".
String formatNumber(int n) {
  final digits = n.abs().toString();
  final buffer = StringBuffer(n < 0 ? '-' : '');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

/// Clock time: 05:52, 12:15…
String formatClock(DateTime time) =>
    '${twoDigits(time.hour)}:${twoDigits(time.minute)}';

/// Countdown: 00:33:52.
String formatCountdown(Duration d) {
  final safe = d.isNegative ? Duration.zero : d;
  final hours = safe.inHours;
  final minutes = safe.inMinutes.remainder(60);
  final seconds = safe.inSeconds.remainder(60);
  return '${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}';
}

const _arabicWeekdays = [
  'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد', //
];

const _arabicMonths = [
  'جانفي', 'فيفري', 'مارس', 'أفريل', 'ماي', 'جوان', //
  'جويلية', 'أوت', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
];

/// "الثلاثاء، 1 ديسمبر"
String formatShortDate(DateTime d) =>
    '${_arabicWeekdays[d.weekday - 1]}، ${d.day} ${_arabicMonths[d.month - 1]}';

/// "الثلاثاء 1 ديسمبر"
String formatDayMonth(DateTime d) =>
    '${_arabicWeekdays[d.weekday - 1]} ${d.day} ${_arabicMonths[d.month - 1]}';

/// "الثلاثاء 1 ديسمبر 2026"
String formatLongDate(DateTime d) =>
    '${_arabicWeekdays[d.weekday - 1]} ${d.day} ${_arabicMonths[d.month - 1]} ${d.year}';

/// Key used to save things per day: "2026-12-01".
String formatDateKey(DateTime d) =>
    '${d.year}-${twoDigits(d.month)}-${twoDigits(d.day)}';

/// Eastern Arabic digits: 12 → "١٢" (used for the verse numbers).
String toArabicDigits(int n) =>
    n.toString().split('').map((d) => '٠١٢٣٤٥٦٧٨٩'[int.parse(d)]).join();
