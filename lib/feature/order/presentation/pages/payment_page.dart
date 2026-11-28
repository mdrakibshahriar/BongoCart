import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentPage extends StatefulWidget {
  final String paymentUrl;

  const PaymentPage({super.key, required this.paymentUrl});

  static Route<bool> route({required String paymentUrl}) =>
      MaterialPageRoute<bool>(
        builder: (_) => PaymentPage(paymentUrl: paymentUrl),
      );

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  late final WebViewController _controller;
  bool _completed = false;
  bool _paymentCallbackRequested = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            if (_isPaymentCallbackUrl(request.url)) {
              _paymentCallbackRequested = true;
            }
            if (_isFailureUrl(request.url)) {
              _finishPayment(false);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onPageFinished: (url) {
            if (_paymentCallbackRequested || _isPaymentCallbackUrl(url)) {
              _finishPayment(true);
            } else if (_isFailureUrl(url)) {
              _finishPayment(false);
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.paymentUrl));
  }

  bool _isPaymentCallbackUrl(String url) {
    final uri = Uri.tryParse(url);
    return uri != null && uri.pathSegments.contains('payment-success');
  }

  bool _isFailureUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return false;
    final values = [
      ...uri.pathSegments,
      ...uri.queryParameters.entries.map(
        (entry) => '${entry.key}=${entry.value}',
      ),
    ].join('&').toLowerCase();
    return values.contains('payment-fail') ||
        values.contains('payment-failed') ||
        values.contains('payment_cancel') ||
        values.contains('status=failed') ||
        values.contains('status=cancelled') ||
        values.contains('tran_type=fail');
  }

  void _finishPayment(bool successful) {
    if (_completed || !mounted) return;
    _completed = true;
    Navigator.of(context).pop(successful);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Payment'),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => _finishPayment(false),
          ),
        ),
        body: WebViewWidget(controller: _controller),
      ),
    );
  }
}
