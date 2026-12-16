import 'package:wedlock_application/resources/widgets/wedlock_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../resources/colors/app_color.dart';

class PaypalCheckoutScreen extends StatefulWidget {
  final String checkoutUrl;

  const PaypalCheckoutScreen({
    Key? key,
    required this.checkoutUrl,
  }) : super(key: key);

  @override
  State<PaypalCheckoutScreen> createState() => _PaypalCheckoutScreenState();
}

class _PaypalCheckoutScreenState extends State<PaypalCheckoutScreen> {
  late final WebViewController _controller;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
          onNavigationRequest: (NavigationRequest request) {
            final String url = request.url.toLowerCase();
            print("Navigating to URL: $url");
            
            // Check for success page or callback
            if (url.contains('success') || (url.contains('wedlock.com.au') && !url.contains('cancel') && url.contains('token='))) {
              Navigator.pop(context, 'success');
              return NavigationDecision.prevent;
            }
            
            // Check for cancel page or callback
            if (url.contains('cancel')) {
              Navigator.pop(context, 'cancel');
              return NavigationDecision.prevent;
            }
            
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.checkoutUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "PayPal Payment",
          style: WedlockAppBar.pageTitle,
        ),
        centerTitle: true,
        backgroundColor: AppColor.whiteColor,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColor.blackColor),
          onPressed: () => Navigator.pop(context, 'cancel'),
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (isLoading)
            const Center(
              child: CircularProgressIndicator(
                color: AppColor.secondaryColor,
              ),
            ),
        ],
      ),
    );
  }
}
