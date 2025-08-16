import 'package:dio/dio.dart';
import 'dio_helper.dart' as options;
import 'injection_container.dart'; // <-- use the getDio() that has interceptors

// --- Global headers ---
Map<String, dynamic> headers = {"Authorization": 'Bearer token'};

// --- Helper class ---
class DioHelper {
  // use getDio() from injection_container.dart (has interceptors)
  final Dio dio = getDio();

  final Options baseOptions = Options(
    receiveDataWhenStatusError: true,
    contentType: "application/json",
    sendTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 30),
    headers: {'accept': 'application/json'},
  );

  // GET

  Future<dynamic> get({
    required String url,
    bool isAuthRequired = false,
    Map<String, dynamic>? query,
    required Map<String, String> headers,
  }) async {
    final opts = baseOptions.copyWith(headers: isAuthRequired ? headers : null);
    try {
      final Response res = await dio.get(
        url,
        queryParameters: query,
        options: opts,
      );
      return res.data;
    } catch (_) {
      return null;
    }
  }

  // POST

  Future<dynamic> post({
    required String url,
    dynamic requestBody,
    bool isAuthRequired = false,
    Map<String, dynamic>? query,
  }) async {
    final opts = baseOptions.copyWith(headers: isAuthRequired ? headers : null);
    try {
      final Response res = await dio.post(
        url,
        data: requestBody,
        queryParameters: query,
        options: opts,
      );
      return res.data;
    } catch (_) {
      return null;
    }
  }

  // PUT
  Future<dynamic> put({
    required String url,
    dynamic requestBody,
    bool isAuthRequired = false,
    Map<String, dynamic>? query,
    required Options options,
  }) async {
    final opts = baseOptions.copyWith(headers: isAuthRequired ? headers : null);
    try {
      final Response res = await dio.put(
        url,
        data: requestBody,
        queryParameters: query,
        options: opts,
      );
      return res.data;
    } catch (_) {
      return null;
    }
  }

  // PATCH

  Future<dynamic> patch({
    required String url,
    dynamic requestBody,
    bool isAuthRequired = false,
    Map<String, dynamic>? query,
  }) async {
    final opts = baseOptions.copyWith(headers: isAuthRequired ? headers : null);
    try {
      final Response res = await dio.patch(
        url,
        data: requestBody,
        queryParameters: query,
        options: opts,
      );
      return res.data;
    } catch (_) {
      return null;
    }
  }

  // DELETE

  Future<dynamic> deleteReq({
    required String url,
    dynamic requestBody,
    bool isAuthRequired = false,
    Map<String, dynamic>? query,
    required Options options,
  }) async {
    final opts = baseOptions.copyWith(headers: isAuthRequired ? headers : null);
    try {
      final Response res = await dio.delete(
        url,
        data: requestBody,
        queryParameters: query,
        options: opts,
      );
      return res.data;
    } catch (_) {
      return null;
    }
  }

  // MULTIPART API

  Future<dynamic> uploadFile({
    required String url,
    Object? requestBody,
    bool isAuthRequired = false,
  }) async {
    final Options baseOptions = Options(
      receiveDataWhenStatusError: true,
      contentType: "application/json",
      sendTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'accept': 'application/json'},
    );

    try {
      Response response;
      if (requestBody == null) {
        response = await dio.post(url, options: baseOptions);   // ✅ use baseOptions
      } else {
        response = await dio.post(url, data: requestBody, options: baseOptions);
      }
      return response.data;
    } catch (error) {
      return null;
    }
  }


}
