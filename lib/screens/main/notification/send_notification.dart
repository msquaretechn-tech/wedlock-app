// ignore_for_file: avoid_print

import 'dart:convert';
import '../../../app/data/APIEndpoints.dart';
import 'get_server_key.dart';
import 'package:http/http.dart' as http;

class SendNotificationService {
   Future<void> sendNotificationUsingApi({
    required String? token,
    required String? title,
    required String? body,
    required Map<String, dynamic>? data,
  }) async {
    try {
      String serverKey = await GetServerKey().getServerKeyToken();
      String url = Endpoints.notificationUrl;

      var headers = <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $serverKey',
      };

      //message
      Map<String, dynamic> message = {
        "message": {
          "token": token,
          "notification": {"body": body, "title": title},
          "data": data,
        }
      };

      final http.Response response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(message),
      );

      if (response.statusCode == 200) {
        print("Notification sent.");
      } else {
        print("We could not send that notification.");
      }
    } catch (e) {
      print("Push notification skipped: $e");
    }
  }
}