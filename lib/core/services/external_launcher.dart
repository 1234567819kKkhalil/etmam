import 'package:etmam/core/utils/phone_formatter.dart';
import 'package:url_launcher/url_launcher.dart';

/// فتح تطبيقات برّا إتمام (واتساب، اتصال، خرائط). بترجع false إذا ما انفتح.
class ExternalLauncher {
  Future<bool> whatsApp(String phone, {String? message}) {
    final uri = Uri.https('wa.me', '/${PhoneFormatter.digitsOnly(phone)}', {'text': ?message});
    return _open(uri);
  }

  /// تطبيق الإيميل لعنوان واحد («تواصل معنا»).
  Future<bool> email(String address) => _open(Uri(scheme: 'mailto', path: address));

  Future<bool> call(String phone) => _open(Uri(scheme: 'tel', path: phone));

  /// تطبيق الخرائط على الإحداثيات، أو على العنوان إذا ما في إحداثيات.
  Future<bool> maps({required String address, double? latitude, double? longitude}) {
    final query = latitude != null && longitude != null ? '$latitude,$longitude' : address;
    return _open(Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': query}));
  }

  // ---------- مشاركة رابط (شيت مشاركة البروفايل) ----------
  Future<bool> shareWhatsApp(String text) => _open(Uri.https('wa.me', '/', {'text': text}));

  Future<bool> shareTelegram({required String url, required String text}) =>
      _open(Uri.https('t.me', '/share/url', {'url': url, 'text': text}));

  Future<bool> shareX(String text) => _open(Uri.https('x.com', '/intent/post', {'text': text}));

  Future<bool> shareSms(String text) => _open(Uri(scheme: 'sms', query: _encodeQuery({'body': text})));

  Future<bool> shareEmail({required String subject, required String body}) =>
      _open(Uri(scheme: 'mailto', query: _encodeQuery({'subject': subject, 'body': body})));

  /// mailto بده %20 بدل + للمسافات.
  static String _encodeQuery(Map<String, String> params) =>
      params.entries.map((entry) => '${entry.key}=${Uri.encodeComponent(entry.value)}').join('&');

  /// رابط عادي (الروابط المرسلة بالشات CH06).
  Future<bool> openUrl(String url) {
    final uri = Uri.tryParse(url);
    return uri == null ? Future.value(false) : _open(uri);
  }

  Future<bool> _open(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Exception {
      return false;
    }
  }
}
