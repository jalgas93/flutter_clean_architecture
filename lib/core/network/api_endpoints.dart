abstract final class ApiEndpoints {
  const ApiEndpoints._();

  // ================= AUTH =================

  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';

  // ================= USER =================

  static const String profile = '/user/profile';
  static const String updateProfile = '/user/update';

  // ================= POSTS =================

  static const String posts = '/posts';
  static const String createPost = '/posts/create';

  static String postById(String id) => '/posts/$id';

  // ================= FILES =================

  static const String uploadFile = '/files/upload';
}
