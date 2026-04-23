import 'dart:io';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'storage_service.dart';

class ApiService extends GetxService {
  static const String baseUrl = 'http://你的服务器IP:8000/api';

  late Dio _dio;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 60),
      headers: {
        'Content-Type': 'application/json',
      },
    ));

    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  Future<Response> get(String path, {Map<String, dynamic>? params}) async {
    return await _dio.get(path, queryParameters: params);
  }

  Future<Response> post(String path, {dynamic data}) async {
    return await _dio.post(path, data: data);
  }

  Future<Response> uploadFile(String path, File file, {Map<String, dynamic>? fields}) async {
    final formData = FormData.fromMap({
      ...?fields,
      'file': await MultipartFile.fromFile(file.path),
    });
    return await _dio.post(path, data: formData);
  }

  Future<Response> uploadFiles(String path, List<File> files, {Map<String, dynamic>? fields}) async {
    final filesData = await Future.wait(
      files.map((f) => MultipartFile.fromFile(f.path)),
    );
    final formData = FormData.fromMap({
      ...?fields,
      'files': filesData,
    });
    return await _dio.post(path, data: formData);
  }

  String getMediaUrl(String path) {
    if (path.startsWith('http')) return path;
    return '$baseUrl$path';
  }
}
