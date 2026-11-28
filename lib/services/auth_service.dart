/// Dịch vụ xác thực giả lập (mock). Thay bằng gọi API thật khi có backend.
class AuthService {
  const AuthService();

  /// Tài khoản demo để đăng nhập thử.
  static const demoEmail = 'demo@quiz.dev';
  static const demoPassword = '123456';

  /// Trả về null nếu đăng nhập thành công, ngược lại trả về thông báo lỗi.
  Future<String?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (email.trim().toLowerCase() == demoEmail && password == demoPassword) {
      return null;
    }
    return 'Email hoặc mật khẩu không đúng';
  }
}
