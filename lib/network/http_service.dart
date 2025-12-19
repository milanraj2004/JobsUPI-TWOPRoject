import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:get/get.dart' as getx;
import 'package:get/get_utils/src/extensions/export.dart';

import '../app/routes/app_pages.dart';
import '../db/prefs.dart';
import '../generated/locales.g.dart';
import '../utils/toast.dart';
import '../utils/utils.dart';
import 'api_constants.dart';

class HttpService {
  final stopwatch = Stopwatch();

  // static Prefs prefs = Prefs();

  static final Dio? _dio = Dio();

  /*..httpClientAdapter = Http2Adapter(
      ConnectionManager(
        idleTimeout: Duration(seconds: 90),
      ),
    );*/
  static final HttpService _instance = HttpService._internal();
  var cancelToken = CancelToken();

  // HttpService._();
  init() {
    doPrint("${_dio.hashCode}");

    // _dio!.options.persistentConnection = true;
  }

  factory HttpService() {
    _dio!.options.headers["x-auth-token-user"] = Prefs.token;
    _dio!.options.headers["x-user-type"] = Prefs.isBuyer ? "Buyer" : "Seller";
    // _dio!.options.headers["x-auth-token-user"] = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2MzI0NjlhYmY3NjYyMzJlNGM4NjA2NGIiLCJyb2xlIjoidXNlciIsImlhdCI6MTY2MzMzMzYwMH0.hArZzKoMJaiqhL0UahSNWwJ8KMzYMxSVzW9lB1yKSZ4";
    _dio!.options.headers["Content-Type"] = "application/json";
    _dio!.options.headers["Accept"] = "application/json";
    _dio!.options.headers["x-auth-language"] =
        Prefs.language == "ar" ? "Arabic" : "English";
    _dio!.options.connectTimeout = const Duration(seconds: 90);
    _dio!.options.receiveTimeout = const Duration(seconds: 90);
    _dio!.options.baseUrl = API.baseUrl;
    return _instance;
  }

  HttpService._internal();

  // static HttpService? _instance;

  static HttpService? get instance {
    _dio!.options.headers["x-auth-token-user"] = Prefs.token;
    _dio!.options.headers["x-user-type"] = Prefs.isBuyer ? "Buyer" : "Seller";
    // _dio!.options.headers["x-auth-token-user"] = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2MzI0NjlhYmY3NjYyMzJlNGM4NjA2NGIiLCJyb2xlIjoidXNlciIsImlhdCI6MTY2MzMzMzYwMH0.hArZzKoMJaiqhL0UahSNWwJ8KMzYMxSVzW9lB1yKSZ4";
    _dio!.options.headers["Content-Type"] = "application/json";
    _dio!.options.headers["Accept"] = "application/json";
    _dio!.options.headers["x-auth-language"] =
        Prefs.language == "ar" ? "Arabic" : "English";
    _dio!.options.headers["Accept-Language"] = "da, en-GB;q=0.8, en;q=0.7";
    _dio!.options.connectTimeout = const Duration(seconds: 90);
    _dio!.options.receiveTimeout = const Duration(seconds: 90);
    _dio!.options.baseUrl = API.baseUrl;
    return _instance;
    /* _dio = Dio()
      ..httpClientAdapter = Http2Adapter(
        ConnectionManager(
          idleTimeout: Duration(seconds: 30),
        ),
      );

    doPrint("dio obj ${_dio.hashCode} ");
    // _instance ??= HttpService._();
    return _instance;*/
  }

  Future<dynamic> get(
      {required String url, Map<String, dynamic>? prams}) async {
    /*_dio!.options.headers["x-auth-token-user"] = "${BoxStorage.getData(TOKENSAVE)}";
    _dio!.options.headers["Content-Type"] = "application/json";
    _dio!.options.headers["Accept"] = "application/json";
    _dio!.options.connectTimeout = Duration(seconds: 30);
    _dio!.options.receiveTimeout = Duration(seconds: 30);*/

    doPrint("Api => ${API.baseUrl}$url/${prams ?? ""}");
    try {
      stopwatch.start();
      Response response = await _dio!
          .get(url, queryParameters: prams ?? {}, cancelToken: cancelToken);
      log("Api Time => ${stopwatch.elapsedMilliseconds}");
      log("Response $url => ${jsonEncode(response.data)}");
      stopwatch.stop();
      stopwatch.reset();
      if (response.statusCode == 401) {
        Toast.showErrorToast(
            response.data['message'] ?? LocaleKeys.loginSessionExpire.tr);
      }
      return response.data;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        Prefs.clearPrefs();
        Toast.showErrorToast(
            e.response?.data?["message"] ?? LocaleKeys.loginSessionExpire.tr);
        // Toast.showErrorToast(LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      } else {
        // Toast.showErrorToast(LocaleKeys.somethingWentWrong.tr);
      }
      FirebaseCrashlytics.instance.recordError(e, e.stackTrace);
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          {
            /// ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.sendTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.receiveTimeout:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.badResponse:
          {
            log("Response => ${e.response}");
            // ExceptionsSnackbar.responseError(message: e.response!.data['message']);
            e.printError();
          }
        case DioExceptionType.cancel:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.unknown:
          {
            // ExceptionsSnackbar.noInternet(message: e.message);
            // Toast.showErrorToast(e.message);
            e.printError();
          }
        case DioExceptionType.badCertificate:
        case DioExceptionType.connectionError:
      }
    }
  }

  Future<dynamic> post(
      {required String url, required Map<String, dynamic> body}) async {
    var formData = FormData.fromMap(body);
    doPrint("Api => $url");
    doPrint("Request => $body");
    doPrint("x-auth-token-user => ${Prefs.token}");

    try {
      stopwatch.start();
      Response response =
          await _dio!.post(url, data: formData, cancelToken: cancelToken);
      log("Api Time => ${stopwatch.elapsedMilliseconds}");
      log("Response =>  ${response.data}");
      stopwatch.stop();
      stopwatch.reset();
      return response.data;
    } on DioException catch (e) {
      doPrint("${e.type} ${e.error.toString()}  ${e.stackTrace}");
      if (e.response?.statusCode == 401) {
        Prefs.clearPrefs();
        Toast.showErrorToast(
            e.response?.data?["message"] ?? LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      }
      FirebaseCrashlytics.instance.recordError(e, e.stackTrace);
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          {
            //ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.sendTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.receiveTimeout:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.badResponse:
          {
            // ExceptionsSnackbar.responseError(message: e.response!.data['message'], error: e.response!);
            // Toast.showErrorToast(e.response!.data['message']);
            e.printError();
          }
        case DioExceptionType.cancel:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.unknown:
          {
            // ExceptionsSnackbar.noInternet();
            Toast.showErrorToast('No Internet');
            e.printError();
          }
        case DioExceptionType.badCertificate:
        case DioExceptionType.connectionError:
      }
    }
  }

  Future<dynamic> postRaw({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    // var formData = FormData.fromMap(body);
    doPrint("Api => ${API.baseUrl}$url");
    doPrint("Request => $body");
    doPrint("x-auth-token-user => ${Prefs.token}");

    try {
      stopwatch.start();
      Response response = await _dio!.post(
        url,
        data: jsonEncode(body),
        cancelToken: cancelToken,
        options: Options(
          headers: {
            HttpHeaders.contentTypeHeader: "application/json",
          },
        ),
      );
      log("Api Time => ${stopwatch.elapsedMilliseconds}");
      log("Response =>  ${jsonEncode(response.data)}");
      stopwatch.stop();
      stopwatch.reset();
      return response.data;
    } on DioException catch (e) {
      doPrint("${e.type} ${e.error.toString()}  ${e.stackTrace}");
      // Toast.showErrorToast(LocaleKeys.somethingWentWrong.tr);
      doPrint("exception => ${e.response}");
      if (e.response?.statusCode == 401) {
        Prefs.clearPrefs();
        Toast.showErrorToast(
            e.response?.data?["message"] ?? LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      }
      FirebaseCrashlytics.instance.recordError(e, e.stackTrace);
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          {
            //ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.sendTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.receiveTimeout:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.badResponse:
          {
            // ExceptionsSnackbar.responseError(message: e.response!.data['message'], error: e.response!);
            // Toast.showErrorToast(e.response!.data['message']);
            e.printError();
          }
        case DioExceptionType.cancel:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.unknown:
          {
            // ExceptionsSnackbar.noInternet();
            Toast.showErrorToast('No Internet');
            e.printError();
          }
        case DioExceptionType.badCertificate:
        case DioExceptionType.connectionError:
      }
    }
  }

  Future<dynamic> postMedia({
    required String url,
    required Map<String, dynamic> body,
    Map<String, String>? headers,
  }) async {
    var formData = FormData.fromMap(body);
    doPrint("Api => $url");
    doPrint("Request => $body");
    doPrint("Token => ${Prefs.token}");
    _dio!.options.headers["x-auth-token-user"] = Prefs.token;
    // _dio!.options.headers["x-auth-token-user"] = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2MzI0NjlhYmY3NjYyMzJlNGM4NjA2NGIiLCJyb2xlIjoidXNlciIsImlhdCI6MTY2MzMzMzYwMH0.hArZzKoMJaiqhL0UahSNWwJ8KMzYMxSVzW9lB1yKSZ4";
    _dio!.options.headers["Content-Type"] = "multipart/form-data";
    _dio!.options.headers["Accept"] = "application/json";
    _dio!.options.connectTimeout = const Duration(seconds: 30);

    try {
      Response response =
          await _dio!.post(url, data: formData, cancelToken: cancelToken);
      log("Response $url => ${jsonEncode(response.data)}");
      return response.data;
    } on DioException catch (e) {
      Toast.showErrorToast(LocaleKeys.somethingWentWrong.tr);
      doPrint("exception => ${e.response}");
      if (e.response?.statusCode == 401) {
        Prefs.clearPrefs();
        Toast.showErrorToast(
            e.response?.data?["message"] ?? LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      }
      FirebaseCrashlytics.instance.recordError(e, e.stackTrace);
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.sendTimeout:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.receiveTimeout:
          {
            //ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.badResponse:
          {
            // ExceptionsSnackbar.responseError(message: e.response!.data['message'], error: e.response!);
            // Toast.showErrorToast(e.response!.data['message']);
            throw Exception(e.response);
          }
        case DioExceptionType.cancel:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.unknown:
          {
            // ExceptionsSnackbar.noInternet();
            Toast.showErrorToast(e.message);
            e.printError();
          }
        case DioExceptionType.badCertificate:
        case DioExceptionType.connectionError:
      }
    }
  }

  Future<dynamic> postStripe({
    required String url,
    required Map<String, dynamic> body,
    required Map<String, String> headers,
  }) async {
    // var formData = FormData.fromMap(body);
    doPrint("Api => $url");
    doPrint("Request => $body");
    doPrint("Token => ${Prefs.token}");
    // _dio!.options.headers["x-auth-token-user"] = Prefs.token;

    // _dio!.options.headers["x-auth-token-user"] = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2MzI0NjlhYmY3NjYyMzJlNGM4NjA2NGIiLCJyb2xlIjoidXNlciIsImlhdCI6MTY2MzMzMzYwMH0.hArZzKoMJaiqhL0UahSNWwJ8KMzYMxSVzW9lB1yKSZ4";
    // _dio!.options.headers["Content-Type"] = "multipart/form-data";
    // _dio!.options.headers["Accept"] = "application/json";
    // _dio!.options.connectTimeout = const Duration(seconds: 30);
    _dio!.options.headers = headers;

    doPrint("Token => ${headers}");

    try {
      Response response =
          await _dio!.post(url, data: body, cancelToken: cancelToken);
      log("Response $url => ${jsonEncode(response.data)}");
      if (response.statusCode == 401) {
        Toast.showErrorToast(
            response.data['message'] ?? LocaleKeys.loginSessionExpire.tr);
      }
      return response.data;
    } on DioException catch (e) {
      // Toast.showErrorToast(LocaleKeys.somethingWentWrong.tr);
      doPrint("exception => ${e.response}");
      if (e.response?.statusCode == 401) {
        Prefs.clearPrefs();
        // Toast.showErrorToast(LocaleKeys.loginSessionExpire.tr);
        Toast.showErrorToast(
            e.response?.data['message'] ?? LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      } else {}
      FirebaseCrashlytics.instance.recordError(e, e.stackTrace);
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.sendTimeout:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.receiveTimeout:
          {
            //ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.badResponse:
          {
            // ExceptionsSnackbar.responseError(message: e.response!.data['message'], error: e.response!);
            // Toast.showErrorToast(e.response!.data['message']);
            throw Exception(e.response);
          }
        case DioExceptionType.cancel:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.unknown:
          {
            // ExceptionsSnackbar.noInternet();
            Toast.showErrorToast(e.message);
            e.printError();
          }
        case DioExceptionType.badCertificate:
        case DioExceptionType.connectionError:
      }
    }
  }

  Future<dynamic> delete(
      {required String url, required Map<String, dynamic> body}) async {
    var formData = FormData.fromMap(body);
    doPrint("Api => $url");
    doPrint("Request $url => $body");
    _dio!.options.headers["x-auth-token-user"] = Prefs.token;
    _dio!.options.headers["Content-Type"] = "application/json";
    _dio!.options.headers["Accept"] = "application/json";
    _dio!.options.connectTimeout = const Duration(seconds: 30);

    try {
      Response response = await _dio!.delete(url, data: formData);
      log("Response => ${jsonEncode(response.data)}");
      return response.data;
    } on DioException catch (e) {
      Toast.showErrorToast(LocaleKeys.somethingWentWrong.tr);
      doPrint("exception => ${e.response}");
      if (e.response?.statusCode == 401) {
        Prefs.clearPrefs();
        Toast.showErrorToast(
            e.response?.data?["message"] ?? LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      }
      FirebaseCrashlytics.instance.recordError(e, e.stackTrace);
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.sendTimeout:
          {
            // ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.receiveTimeout:
          {
            //ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.badResponse:
          {
            // Toast.showErrorToast(e.response!.data['message']);
            // ExceptionsSnackbar.responseError(message: e.response!.data['message'], error: e.response!);
            e.printError();
          }
        case DioExceptionType.cancel:
          {
            //ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.unknown:
          {
            // ExceptionsSnackbar.noInternet();
            Toast.showErrorToast('No Internet');
            e.printError();
          }
        case DioExceptionType.badCertificate:
        case DioExceptionType.connectionError:
      }
    }
  }

  Future<dynamic> putRaw(
      {required String url, required Map<String, dynamic> body}) async {
    // var formData = FormData.fromMap(body);
    doPrint("Api => ${API.baseUrl}$url");
    doPrint("Request => $body");
    _dio!.options.headers["x-auth-token-user"] = Prefs.token;
    _dio!.options.headers["Content-Type"] = "application/json";
    _dio!.options.headers["Accept"] = "application/json";
    _dio!.options.connectTimeout = const Duration(seconds: 30);
    try {
      Response response = await _dio!.put(url, data: jsonEncode(body));
      log("Response $url => ${jsonEncode(response.data)}");
      if (response.statusCode == 401) {
        Prefs.clearPrefs();
        // Toast.showErrorToast(LocaleKeys.loginSessionExpire.tr);
        Toast.showErrorToast(
            response.data['message'] ?? LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      }
      return response.data;
    } on DioException catch (e) {
      doPrint("exception => ${e.response}");
      if (e.response?.statusCode == 401) {
        Prefs.clearPrefs();
        Toast.showErrorToast(
            e.response?.data?["message"] ?? LocaleKeys.loginSessionExpire.tr);
        // Toast.showErrorToast(LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      } else {
        // Toast.showErrorToast(LocaleKeys.somethingWentWrong.tr);
      }
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.sendTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.receiveTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.badResponse:
          {
            // ExceptionsSnackbar.responseError(message: e.response!.data['message'], error: e.response!);
            // Toast.showErrorToast(e.response!.data['message']);
            e.printError();
          }
        case DioExceptionType.cancel:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            Toast.showErrorToast(e.message);
            e.printError();
          }
        case DioExceptionType.unknown:
          {
            // ExceptionsSnackbar.noInternet();
            Toast.showErrorToast('No Internet');
            e.printError();
          }
        case DioExceptionType.badCertificate:
          break;
        case DioExceptionType.connectionError:
          break;
      }
    }
  }

  Future<dynamic> put(
      {required String url, required Map<String, dynamic> body}) async {
    var formData = FormData.fromMap(body);
    doPrint("Api => $url");
    doPrint("Request $url => $body");
    _dio!.options.headers["x-auth-token-user"] = Prefs.token;
    _dio!.options.headers["Content-Type"] = "application/json";
    _dio!.options.headers["Accept"] = "application/json";
    _dio!.options.connectTimeout = const Duration(seconds: 30);

    try {
      Response response = await _dio!.put(url, data: formData);
      log("Response $url => ${jsonEncode(response.data)}");
      return response.data;
    } on DioException catch (e) {
      Toast.showErrorToast(LocaleKeys.somethingWentWrong.tr);
      doPrint("exception => ${e.response}");
      if (e.response?.statusCode == 401) {
        Prefs.clearPrefs();
        Toast.showErrorToast(
            e.response?.data?["message"] ?? LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      }
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.sendTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.receiveTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.badResponse:
          {
            // ExceptionsSnackbar.responseError(message: e.response!.data['message'], error: e.response!);
            // Toast.showErrorToast(e.response!.data['message']);
            e.printError();
          }
        case DioExceptionType.cancel:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            Toast.showErrorToast(e.message);
            e.printError();
          }
        case DioExceptionType.unknown:
          {
            // ExceptionsSnackbar.noInternet();
            Toast.showErrorToast('No Internet');
            e.printError();
          }
        case DioExceptionType.badCertificate:
          break;
        case DioExceptionType.connectionError:
          break;
      }
    }
  }

  Future<dynamic> patch({
    required String url,
    required Map<String, dynamic> body,
    bool isFormData = false,
  }) async {
    var formData = FormData.fromMap(body);
    doPrint("Api => $url");
    doPrint("Request $url => $body ");
    doPrint("token => ${Prefs.token}");
    _dio!.options.headers["x-auth-token-user"] = Prefs.token;
    _dio!.options.headers["Accept"] = "application/json";
    if (isFormData) {
      _dio!.options.headers["Content-Type"] = "multipart/form-data";
    } else {
      _dio!.options.headers["Content-Type"] = "application/json";
    }
    _dio!.options.connectTimeout = const Duration(seconds: 30);

    try {
      Response response = await _dio!
          .patch(url, data: isFormData ? formData : jsonEncode(body));
      log("Response =>  ${response.statusCode} ${jsonEncode(response.data)}");
      if (response.statusCode == 401) {
        Toast.showErrorToast("message");
        // Toast.showErrorToast(
        //     response.data?['message'] ?? LocaleKeys.loginSessionExpire.tr);
      }
      return response.data;
    } on DioException catch (e) {
      doPrint("exception => ${e.response?.statusCode} ${e.response}");
      if (e.response?.statusCode == 401) {
        Prefs.clearPrefs();
        // Toast.showErrorToast(LocaleKeys.loginSessionExpire.tr);
        Toast.showErrorToast(
            e.response?.data?["message"] ?? LocaleKeys.loginSessionExpire.tr);
        // getx.Get.offAllNamed(Routes.LOGIN);
      } else {
        Toast.showErrorToast(LocaleKeys.somethingWentWrong.tr);
      }
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.sendTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.receiveTimeout:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            e.printError();
          }
        case DioExceptionType.badResponse:
          {
            // ExceptionsSnackbar.responseError(message: e.response!.data['message'], error: e.response!);
            Toast.showErrorToast(e.response!.data['message']);
            e.printError();
          }
        case DioExceptionType.cancel:
          {
            //  ExceptionsSnackbar.somethingWent(message: e.message);
            Toast.showErrorToast(e.message);
            e.printError();
          }
        case DioExceptionType.unknown:
          {
            // ExceptionsSnackbar.noInternet();
            Toast.showErrorToast('No Internet');
            e.printError();
          }
        case DioExceptionType.badCertificate:
          break;
        case DioExceptionType.connectionError:
          break;
      }
    }
  }
}
