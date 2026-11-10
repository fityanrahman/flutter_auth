import 'dart:convert';

class JwtUtils {
  JwtUtils._();

  /// Reads the `exp` claim of a JWT and returns whether it is already in the
  /// past. Tokens that cannot be decoded are treated as not expired so the API
  /// remains the source of truth.
  static bool isExpired(String token) {
    final parts = token.split('.');
    if (parts.length != 3) return false;

    try {
      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );
      if (payload is! Map) return false;

      final exp = payload['exp'];
      if (exp is! num) return false;

      final expiresAt = DateTime.fromMillisecondsSinceEpoch(exp.toInt() * 1000);
      return expiresAt.isBefore(DateTime.now());
    } catch (_) {
      return false;
    }
  }
}
