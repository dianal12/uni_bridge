import 'package:intl/intl.dart';

String formatDate(DateTime date) {
  return DateFormat('yyyy.MM.dd').format(date);
}

String formatTimeAgo(DateTime date) {
  final Duration diff = DateTime.now().difference(date);
  if (diff.inDays > 7) {
    return formatDate(date);
  } else if (diff.inDays > 0) {
    return '${diff.inDays}일 전';
  } else if (diff.inHours > 0) {
    return '${diff.inHours}시간 전';
  } else if (diff.inMinutes > 0) {
    return '${diff.inMinutes}분 전';
  } else {
    return '방금 전';
  }
}