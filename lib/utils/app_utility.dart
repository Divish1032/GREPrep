class AppUtility {
  static String timeAgo(DateTime dateTime) {
    final now = DateTime.now();
    // Ensure we’re not comparing a future date
    final earlier = dateTime.isBefore(now) ? dateTime : now;
    final diff = now.difference(earlier);

    // If less than 1 hour, show “Just now”
    if (diff.inHours == 0) {
      return 'Just now';
    }

    // If less than 24 hours, show hours
    if (diff.inHours < 24) {
      final hrs = diff.inHours;
      return hrs == 1 ? '1 hr ago' : '$hrs hrs ago';
    }

    // Otherwise, show days
    final days = diff.inDays;
    return days == 1 ? '1 day ago' : '$days days ago';
  }
}
