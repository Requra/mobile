import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:requra/core/theme/color_manager.dart';
import 'package:requra/core/theme/font_manager.dart';
import 'package:requra/core/theme/style_manager.dart';

class StripeWebViewScreen extends StatefulWidget {
  final String url;

  const StripeWebViewScreen({super.key, required this.url});

  @override
  State<StripeWebViewScreen> createState() => _StripeWebViewScreenState();
}

class _StripeWebViewScreenState extends State<StripeWebViewScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
            });
          },
          onNavigationRequest: (NavigationRequest request) {
            // Intercept success URLs
            if (request.url.toLowerCase().contains('success') || 
                request.url.toLowerCase().contains('return')) {
              Navigator.pop(context, true); // Indicate success
              return NavigationDecision.prevent;
            }
            if (request.url.toLowerCase().contains('cancel')) {
              Navigator.pop(context, false);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundHomeScreen,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.darkgrey),
        title: Text(
          'Checkout',
          style: semiBoldStyle(
            fontSize: FontSize.font18,
            color: AppColors.darkgrey,
          ),
        ),
        actions: [
          // "Fake it" button as requested to ensure we can show success
          TextButton(
            onPressed: () {
              // Simulate a successful subscription
              Navigator.pop(context, true);
            },
            child: Text(
              'Success',
              style: semiBoldStyle(
                fontSize: FontSize.font14,
                color: AppColors.primary,
              ),
            ),
          )
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
        ],
      ),
    );
  }
}
