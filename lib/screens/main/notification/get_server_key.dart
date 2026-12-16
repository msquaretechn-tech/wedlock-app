/// Firebase service account credentials must NEVER be embedded in client apps.
/// Push notifications should be dispatched through your backend at api.wedlock.com.au.
class GetServerKey {
  Future<String> getServerKeyToken() async {
    throw UnsupportedError(
      'Client-side Firebase Admin credentials have been removed. '
      'Send FCM notifications via api.wedlock.com.au.',
    );
  }
}
