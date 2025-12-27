import 'package:dio/dio.dart';
import 'package:shop/constants/index.dart';
import 'package:shop/stores/token_manager.dart';

class DioRequest {
  final _dio = Dio();
  DioRequest() {
    _dio.options
      ..baseUrl = GlobalConstants.baseUrl
      ..connectTimeout = Duration(seconds: GlobalConstants.timeOut)
      ..sendTimeout = Duration(seconds: GlobalConstants.timeOut)
      ..receiveTimeout = Duration(seconds: GlobalConstants.timeOut);
    _addInterceptor();
  }

  void _addInterceptor() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // 添加 token 到请求头
          final token = tokenManager.getToken();
          if (token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          handler.next(options);
        },
        onResponse: (response, handler) {
          // http 状态码
          if (response.statusCode! >= 200 && response.statusCode! < 300) {
            handler.next(response);
          } else {
            handler.reject(
              DioException(requestOptions: response.requestOptions),
            );
          }
        },
        onError: (error, handler) {
          // handler.reject(error);
          handler.reject(
            DioException(
              requestOptions: error.requestOptions,
              message: error.response?.data["msg"] ?? "",
            ),
          );
        },
      ),
    );
  }

  Future<dynamic> get(String url, {Map<String, dynamic>? params}) {
    return _handleResponse(_dio.get(url, queryParameters: params));
  }

  Future<dynamic> post(String url, {Map<String, dynamic>? data}) {
    return _handleResponse(_dio.post(url, data: data));
  }

  Future<dynamic> _handleResponse(Future<Response<dynamic>> task) async {
    Response<dynamic> res = await task;
    final data = res.data as Map<String, dynamic>;
    if (data["code"] == GlobalConstants.successCode) {
      return data["result"];
    }
    throw DioException(
      requestOptions: res.requestOptions,
      message: data["msg"] ?? "加载数据异常",
    );
  }
}

// 单例
final dioRequest = DioRequest();
