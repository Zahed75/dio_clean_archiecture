import 'dart:convert';
import 'package:dio/dio.dart';
import '../utils/print_value.dart';

Dio getDio() {
  final dio = Dio();

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
        // Log URL & headers
        printValue(options.uri.toString(), tag: 'API URL:');
        printValue(options.headers, tag: 'HEADER:');
        printValue(tag: 'REQUEST BODY:', jsonEncode(options.data));
        options.baseUrl = "";
        return handler.next(options);
      },

      onResponse: (Response response, ResponseInterceptorHandler handler) {
        printValue(response.data, tag: 'API RESPONSE:');
        printValue(tag:'HEADER',response.requestOptions.data);
        return handler.next(response);
      },

      onError: (DioException e, ErrorInterceptorHandler handler) {
        printValue('${e.response?.statusCode}', tag: 'STATUS CODE:');
        printValue(e.response?.data ?? e.message ?? '', tag: 'ERROR DATA:');
        return handler.next(e);
      },
    ),
  );

  return dio;
}
