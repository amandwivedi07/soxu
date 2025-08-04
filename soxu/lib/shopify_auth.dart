import 'dart:developer';

import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:soxu/utils/custom_web.dart';

class ShopifyAuthService {
  final FirebaseFunctions _functions = FirebaseFunctions.instance;

  Future<void> initiateShopifyLogin(BuildContext context) async {
    try {
      // Call the Firebase Cloud Function to initiate OAuth
      final HttpsCallableResult result =
          await _functions.httpsCallable('initiateShopifyOAuth').call();

      // Extract the authorization URL and code verifier
      final String authorizationUrl = result.data['authorizationUrl'];
      final String codeVerifier = result.data['codeVerifier'];
      final String state = result.data['state'];

      log(authorizationUrl);

      // Launch the authorization URL in a WebView
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => CustomWebView(
                  url: authorizationUrl,
                  redirectUrl: "shop.78993424663.app",
                  onRedirect: (Uri uri) {
                    _handleDeepLink(context, uri, codeVerifier);
                  },
                )),
      );
    } catch (e) {
      // Handle any errors
      print('OAuth Initiation Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to start login process')),
      );
    }
  }

  void _handleDeepLink(
      BuildContext context, Uri uri, String codeVerifier) async {
    if (uri.scheme == 'shop.78993424663.app' && uri.host == 'callback') {
      final String? code = uri.queryParameters['code'];
      final String? returnedState = uri.queryParameters['state'];

      if (code != null) {
        try {
          // Exchange the authorization code for tokens
          final HttpsCallableResult tokenResult =
              await _functions.httpsCallable('exchangeOAuthCode').call({
            'code': code,
            'codeVerifier': codeVerifier,
          });

          // Extract tokens
          final String accessToken = tokenResult.data['accessToken'];
          final String refreshToken = tokenResult.data['refreshToken'];

          // Store tokens securely (e.g., using flutter_secure_storage)
          _onSuccessfulAuthentication(accessToken, refreshToken);

          // Close the WebView and navigate to the next screen
          Navigator.pop(context);
        } catch (e) {
          print('Token Exchange Error: $e');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Authentication failed')),
          );
        }
      }
    }
  }

  void _onSuccessfulAuthentication(String accessToken, String refreshToken) {
    // Implement post-authentication logic
    print('Successfully authenticated');
    print('Access Token: $accessToken');
    print('Refresh Token: $refreshToken');
  }
}
