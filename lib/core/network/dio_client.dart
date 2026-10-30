import 'package:dio/dio.dart';

import 'package:rand_npc/core/constants/api_constants.dart';

class DioClient {
  late final Dio dio;

  DioClient() { dio = Dio( BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        contentType: Headers.jsonContentType,
      ),
    );
  }
}