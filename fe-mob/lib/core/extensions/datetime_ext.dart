import 'package:intl/intl.dart';

extension DateTimeExt on DateTime {
  String get toFormattedDate => DateFormat('dd MMM yyyy').format(this);

  String get toFormattedDateTime => DateFormat('dd MMM yyyy, HH:mm').format(this);

  String get toFormattedTime => DateFormat('HH:mm').format(this);

  String get toFormattedDateShort => DateFormat('dd/MM/yyyy').format(this);

  String get toIsoString => toUtc().toIso8601String();

  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isThisWeek {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return isAfter(startOfWeek.copyWith(hour: 0, minute: 0, second: 0));
  }

  String get relativeTime {
    final now = DateTime.now();
    final diff = now.difference(this);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return toFormattedDate;
  }
}
