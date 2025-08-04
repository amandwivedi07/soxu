import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CustomWebView extends StatefulWidget {
  final String url;
  final String? redirectUrl, title;
  final Function? onRedirect;
  final bool isBackAllowed;
  const CustomWebView(
      {required this.url,
      this.redirectUrl,
      this.onRedirect,
      super.key,
      this.title,
      this.isBackAllowed = true});

  @override
  State<CustomWebView> createState() => _CustomWebViewState();
}

class _CustomWebViewState extends State<CustomWebView> {
  late WebViewController controller;

  @override
  void initState() {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            if (widget.redirectUrl != null &&
                request.url.contains(widget.redirectUrl!)) {
              widget.onRedirect!();
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
    super.initState();
  }

  @override
  void dispose() {
    controller;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => widget.isBackAllowed,
      child: Scaffold(
        appBar: widget.isBackAllowed
            ? AppBar(
                title: Text(widget.title ?? ''),
                leading: IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: AppColors.blackColor,
                  ),
                  onPressed: Get.back,
                ),
              )
            : null,
        body: SafeArea(child: WebViewWidget(controller: controller)),
      ),
    );
  }
}
