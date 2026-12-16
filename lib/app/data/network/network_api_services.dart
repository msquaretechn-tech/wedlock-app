import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'base_api_services.dart';

class RequestTimeOut implements Exception {
  final String message;
  RequestTimeOut(this.message);
  @override
  String toString() => 'RequestTimeOut: $message';
}

class InternetException implements Exception {
  final String message;
  InternetException(this.message);
  @override
  String toString() => 'InternetException: $message';
}

class BadRequestException implements Exception {
  final String message;
  BadRequestException(this.message);
  @override
  String toString() => 'BadRequestException: $message';
}

class UnauthorisedException implements Exception {
  final String message;
  UnauthorisedException(this.message);
  @override
  String toString() => 'UnauthorisedException: $message';
}

class NotFoundException implements Exception {
  final String message;
  NotFoundException(this.message);
  @override
  String toString() => 'NotFoundException: $message';
}

class ServerException implements Exception {
  final String message;
  ServerException(this.message);
  @override
  String toString() => 'ServerException: $message';
}

//Authenticated Api Services
class ApiHelper {
  Future<dynamic> postApi(var data, String url, String jwtToken) async {
    if (kDebugMode) {
      print("data:$data");
      print("jwt:$jwtToken");
      print("url:$url");
    }

    dynamic responseJson;
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': jwtToken,
        },
        body: jsonEncode(data),
      );

      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException('No Internet connection');
    } on TimeoutException {
      throw RequestTimeOut('Request timed out');
    } catch (error) {
      throw Exception('Error: $error');
    }

    if (kDebugMode) {
      print(responseJson);
    }

    return responseJson;
  }

  Future<dynamic> postMultipartApi(
      //var data,
     List<File>? files,
      String url,
      String jwtToken,
      ) async {
    if (kDebugMode) {
      print(url);
    }

    dynamic responseJson;

    try {
      var request = http.MultipartRequest('POST', Uri.parse(url));

      request.headers['Authorization'] = jwtToken;

      if (files != null) {
        for (File file in files) {
          request.files.add(await http.MultipartFile.fromPath('profileImage', file.path));
        }
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      responseJson = returnResponse(response);

    } on SocketException {
      throw InternetException('No Internet connection');
    } on TimeoutException {
      throw RequestTimeOut('Request timed out');
    } catch (error) {
      // Handle other exceptions
      throw Exception('Error: $error');
    }

    if (kDebugMode) {
      print(responseJson);
    }

    return responseJson;
  }


  Future<dynamic> putMultipartApi(
      List<File>? files,
      String url,
      String jwtToken,
      ) async {
    if (kDebugMode) {
      print(url);
    }

    dynamic responseJson;

    try {
      var request = http.MultipartRequest('PUT', Uri.parse(url));
      request.headers['Authorization'] = jwtToken;

      if (files != null) {
        for (File file in files) {
          request.files.add(
            await http.MultipartFile.fromPath('profileImage', file.path),
          );
        }
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      responseJson = returnResponse(response);

    } on SocketException {
      throw InternetException('No Internet connection');
    } on TimeoutException {
      throw RequestTimeOut('Request timed out');
    } catch (error) {
      throw Exception('Error: $error');
    }

    if (kDebugMode) {
      print(responseJson);
    }
    return responseJson;
  }

  Future<dynamic> getApi(String url, String jwtToken) async {
    if (kDebugMode) {
      print(url);
      print(jwtToken);
    }

    dynamic responseJson;

    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          if (jwtToken != null) 'Authorization':jwtToken,
          'Content-Type': 'application/json', // Include Content-Type header
        },
      );

      responseJson = returnResponse(response);

    } on SocketException {
      throw InternetException('No Internet connection');
    } on TimeoutException {
      throw RequestTimeOut('Request timed out');
    } catch (error) {
      throw Exception('Error: $error');
    }

    if (kDebugMode) {
      print(responseJson);
    }
    return responseJson;
  }

  Future<dynamic> deleteApi(String url, String? jwtToken , var data,) async {
    if (kDebugMode) {
      print(url);
      print(jwtToken);
      if (data != null) print('Body: $data');
    }

    dynamic responseJson;

    try {
      final response = await http.delete(
        Uri.parse(url),
        headers: {
          if (jwtToken != null) 'Authorization': jwtToken,
          'Content-Type': 'application/json', // Include Content-Type header
        },
        body: data != null ? jsonEncode(data) : null, // Pass body if provided

      );

      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException('No Internet connection');
    } on TimeoutException {
      throw RequestTimeOut('Request timed out');
    } catch (error) {
      throw Exception('Error: $error');
    }

    if (kDebugMode) {
      print(responseJson);
    }
    return responseJson;
  }


  Future<dynamic> getApi1(String url, String? jwtToken, {Map<String, dynamic>? queryParameters}) async {
    final uri = Uri.parse(url).replace(queryParameters: queryParameters);
    if (kDebugMode) {
      print("url: $uri");
      print("jwt: $jwtToken");
      print("data: $queryParameters");
    }
    dynamic responseJson;



    try {
      final response = await http.get(
        uri,
        headers: {
          if (jwtToken != null) 'Authorization': jwtToken,
          'Content-Type': 'application/json',
        },
      );

      responseJson = returnResponse(response);
      if (kDebugMode) {
        print('responseJson: $responseJson');
      }

    } on SocketException {
      throw InternetException('No Internet connection');
    } on TimeoutException {
      throw RequestTimeOut('Request timed out');
    } catch (error) {
      throw Exception('Error: $error');
    }


    return responseJson;
  }

  Future<dynamic> putApi(var data , String url, String? jwtToken) async {
    if (kDebugMode) {
      print(url);
      print(jwtToken);
      print(data);
    }

    dynamic responseJson;

    try {
      final response = await http.put(
        Uri.parse(url),
        headers: {
          if (jwtToken != null) 'Authorization': jwtToken,
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      );

      responseJson = returnResponse(response);

    } on SocketException {
      throw InternetException('No Internet connection');
    } on TimeoutException {
      throw RequestTimeOut('Request timed out');
    } catch (error) {
      throw Exception('Error: $error');
    }

    if (kDebugMode) {
      print(responseJson);
    }
    return responseJson;
  }

  Future<dynamic> patchApi(var data , String url, String? jwtToken) async {
    if (kDebugMode) {
      print(url);
      print(jwtToken);
      print(data);
    }

    dynamic responseJson;

    try {
      final response = await http.patch(
        Uri.parse(url),
        headers: {
          if (jwtToken != null) 'Authorization': jwtToken,
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      );

      responseJson = returnResponse(response);

    } on SocketException {
      throw InternetException('No Internet connection');
    } on TimeoutException {
      throw RequestTimeOut('Request timed out');
    } catch (error) {
      throw Exception('Error: $error');
    }

    if (kDebugMode) {
      print(responseJson);
    }
    return responseJson;
  }


  dynamic returnResponse(http.Response response) {
    if (kDebugMode && response.statusCode >= 400) {
      debugPrint(
        'API Error ${response.request?.method ?? ''} ${response.request?.url ?? ''} '
        '-> ${response.statusCode}: ${response.body}',
      );
    }
    switch (response.statusCode) {
      case 200:
        return json.decode(response.body);
      case 201:
        return json.decode(response.body);
      case 204:
        return null;
      case 400:
        throw BadRequestException(response.body);
      case 401:
      case 403:
        throw UnauthorisedException(response.body);
      case 404:
        throw NotFoundException(response.body);
      case 500:
        throw ServerException(response.body);
      default:
        throw Exception(
            'We could not load this. Check your connection and try again.');
    }
  }
}
//un authentic api services
class NetworkApiServices extends BaseApiServices {
  @override
  Future<dynamic> getApi(String url) async {
    if (kDebugMode) {
      print(url);
    }

    dynamic responseJson;
    try {
      final response = await http.get(Uri.parse(url));
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException('');
    } on RequestTimeOut {
      throw RequestTimeOut('');
    }
    return responseJson;
  }

  @override
  Future<dynamic> postApi(var data, String url) async {
    if (kDebugMode) {
      print(url);
      print(data);
    }

    dynamic responseJson;
    try {
      final response = await http
          .post(Uri.parse(url),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode(data))
          .timeout(const Duration(seconds: 20));
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException('No Internet connection');
    } on TimeoutException {
      throw RequestTimeOut('Request timed out');
    } on RequestTimeOut {
      throw RequestTimeOut('Request timed out');
    }
    if (kDebugMode) {
      print(responseJson);
    }
    return responseJson;
  }

  dynamic returnResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return _sanitizeResponseMessages(json.decode(response.body));
    } else {
      try {
        dynamic responseJson = jsonDecode(response.body);
        return _sanitizeResponseMessages(responseJson);
      } catch (_) {
        throw Exception(
            'We could not load this. Check your connection and try again.');
      }
    }
  }

  /// Maps raw technical auth/session error codes to member-friendly messages.
  dynamic _sanitizeResponseMessages(dynamic data) {
    if (data is Map && data['message'] is String) {
      final msg = data['message'] as String;
      if (msg.contains('INVALID_LOGIN_CREDENTIALS')) {
        data['message'] = 'That email address or password is not right.';
      } else if (msg.contains('JWT Token not found')) {
        data['message'] = 'Your session has ended. Please sign in again.';
      }
    }
    return data;
  }
}
