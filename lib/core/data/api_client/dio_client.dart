import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../config/constants.dart';


class Api {
  final Dio dio;
  Api._internal(this.dio); // Private constructor accepting Dio instance

  static Api? _instance; // Nullable singleton instance

  factory Api({required SharedPreferences preferences}) {
    Dio dio = createDio(); // Create Dio instance with provided parameters
    _instance = Api._internal(dio); // Initialize singleton instance
    return _instance!; // Return singleton instance
  }

  static Dio createDio() {
    // Function to create and configure Dio instance
    var dio = Dio(
      BaseOptions(
        baseUrl: Constants.serverURL,
        receiveTimeout: Duration(milliseconds: 60000), // 60 seconds
        connectTimeout: Duration(milliseconds: 60000),
        sendTimeout: Duration(milliseconds: 60000),

        receiveDataWhenStatusError: true,
        responseType: ResponseType.json,
        headers: {'Accept': '*/*'},
      ),
    );

    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true, requestHeader: true));

    return dio;
  }
}

