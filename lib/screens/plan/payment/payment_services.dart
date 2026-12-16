class PaymentServices {
  Future<Map<String, dynamic>> createPaymentIntent(
      String amount, String currency, String planId, String userId) async {
    // PaymentIntent creation must happen on the backend (api.wedlock.com.au)
    // so no Stripe secret key is ever bundled in the client app.
    throw UnsupportedError(
      'Direct client-side PaymentIntent creation is disabled. '
      'Call your backend endpoint to obtain a clientSecret.',
    );
  }
}
