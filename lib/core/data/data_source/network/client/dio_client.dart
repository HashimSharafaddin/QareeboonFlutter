import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../config/constants.dart';


class Api {
  final Dio dio;
  Api._internal(this.dio); // Private constructor accepting Dio instance

  static Api? _instance; // Nullable singleton instance

  // Factory constructor with parameters
  factory Api({required SharedPreferences preferences}) {
    String baseUrl = serverURL;
    String authToken = preferences.getString('userToken') ?? '';
    Dio dio = createDio(baseUrl: baseUrl, authorization: authToken); // Create Dio instance with provided parameters
    _instance = Api._internal(dio); // Initialize singleton instance
    return _instance!; // Return singleton instance
  }

  static Dio createDio({
    String baseUrl = '',
    String authorization = '',
  }) {
    // Function to create and configure Dio instance
    var dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        receiveTimeout: 600000, // 60 seconds
        connectTimeout: 60000,
        sendTimeout: 600000,

        receiveDataWhenStatusError: true,
        responseType: ResponseType.json,
        headers: {
          'Accept': '*/*',
          // 'Accept': 'application/json',
          // 'Authorization': authorization,

        },
      ),
    );

    dio.interceptors.addAll({LogInterceptor(requestBody: true, responseBody: true, request: true)});

    return dio;
  }
}

