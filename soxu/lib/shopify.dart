import 'package:cloud_functions/cloud_functions.dart';
import 'package:url_launcher/url_launcher.dart';

class ShopifyOAuthService {
  final FirebaseFunctions _functions = FirebaseFunctions.instance;

  Future<void> initiateOAuth() async {
    try {
      // Call cloud function to get authorization parameters
      final result =
          await _functions.httpsCallable('initiateShopifyOAuth').call();

      final authorizationUrl = result.data['authorizationUrl'];
      final codeVerifier = result.data['codeVerifier'];
      final state = result.data['state'];

      // Launch authorization URL
      if (await canLaunch(authorizationUrl)) {
        await launch(authorizationUrl,
            forceSafariVC: false, forceWebView: false);
      }
    } catch (e) {
      print('OAuth Initiation Error: $e');
    }
  }

  Future<Map<String, dynamic>> exchangeCode(
      {required String code,
      required String codeVerifier,
      required String state}) async {
    try {
      final result = await _functions
          .httpsCallable('exchangeOAuthCode')
          .call({'code': code, 'codeVerifier': codeVerifier, 'state': state});

      return {
        'accessToken': result.data['accessToken'],
        'refreshToken': result.data['refreshToken'],
        'expiresIn': result.data['expiresIn']
      };
    } catch (e) {
      print('Token Exchange Error: $e');
      rethrow;
    }
  }
}
