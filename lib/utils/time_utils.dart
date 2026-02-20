class TimeUtils {
  static String getTimeAgo(DateTime postedTime) {
    final DateTime now = DateTime.now();
    final Duration difference = now.difference(postedTime);

    if (difference.inDays >= 365) {
      final int years = (difference.inDays / 365).floor();
      return '$years year ago';
    } else if (difference.inDays >= 30) {
      final int months = (difference.inDays / 30).floor();
      return '$months month ago';
    } else if (difference.inDays >= 1) {
      return '${difference.inDays} day ago';
    } else if (difference.inHours >= 1) {
      return '${difference.inHours} hour ago';
    } else if (difference.inMinutes >= 1) {
      return '${difference.inMinutes} minute ago';
    } else {
      return 'Just now';
    }
  }
}
