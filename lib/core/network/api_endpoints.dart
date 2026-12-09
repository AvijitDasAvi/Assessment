abstract final class ApiEndpoints {
  static const baseUrl = 'https://api.notice101.mock';
  static const notices = '/notices';
  static const readAll = '/notices/read-all';

  static String markRead(String id) => '/notices/$id/read';
  static String markUnread(String id) => '/notices/$id/unread';
}
