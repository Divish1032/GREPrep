import 'dart:io';

import 'package:dio/dio.dart';

const Map<String, String> defaultHeaders = {HttpHeaders.contentTypeHeader: "application/json"};

class DioService {
  Future<dynamic> post(String url, dynamic data, {Map<String, String>? headers}) async {
    var dio = Dio();
    final response = await dio.post(url, options: Options(headers: headers ?? defaultHeaders), data: data);
    return response.data;
  }

  Future<dynamic> get(String url, {Map<String, String>? headers}) async {
    var dio = Dio();
    final response = await dio.get(url, options: Options(headers: headers ?? defaultHeaders));
    return response.data;
  }
}
