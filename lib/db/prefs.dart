import 'dart:collection';
import 'dart:convert';
import 'dart:math';

// ignore: depend_on_referenced_packages
// import 'package:geolocator/geolocator.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:jewellery/app/modules/create_account/model/create_account_model.dart';

// import 'package:mega_mart/app/modules/login/model/LoginResponse.dart';
// import 'package:mega_mart/app/modules/registration/model/signup_model.dart';
// import 'package:mega_mart/utills/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/constants.dart';


// import '../app/modules/auth/login/model/LoginResponse.dart';
// import '../app/modules/auth/login/model/LoginResponse.dart';

class Prefs {
  static void doPrint(Object? message) {
    print(message);
  }

  static const String kTokenData = "TOKEN";
  static const String kCartCount = "CART_COUNT";
  static const String kFcmTokenData = "FCM_TOKEN";
  static const String kDeviceId = "kDeviceId";
  static const String kIsLogin = "IS_LOGIN";
  static const String kLanguage = "LANGUAGE";
  static const String kSignUp = "SIGNUP_DATA";
  static const String kUserId = "USER_ID";
  static const String kLoginData = "LOGIN_DATA";
  static const String kLocationData = "LOCATION_DATA";
  static const String kMobile = "MOBILE";
  static const String kEMAIL = "EMAIL";
  static const String kPass = "Pass";
  static const String kCountryCode = "COUNTRY_CODE";
  static const String kOTP = "OTP";
  static const String kProfileDialogTime = "ProfileDialogTime";
  static const String kIsEmailVerify = "IsEmailVerify";
  static const String kIsPhoneVerify = "IsPhoneVerify";
  static const String kEmailOTP = "EmailOTP";
  static const String kPhoneOTP = "PhoneOTP";
  static const String kForgetPassword = "FORGET_PASSWORD";
  static const String kLoginWithOtp = "LOGIN_WITH_OTP";
  static const String kFaceData = "FACE_DATA";
  static const String kIsBuyer = "IS_BUYER";
  static const String kRole = "ROLE";

  static SharedPreferences? prefs;
  static final box = GetStorage();

  static var kIsEmail = "kIsEmail";

  static String get token =>
      getToken() ?? ""; //BoxStorage.getData(kTokenData) ?? "";
  static String get fcmToken => getFcmToken() ?? "";

  static String get deviceId => getDeviceId() ?? "";

  static String get profileDialogTime => getProfileDialogTime() ?? "";

  static bool? get isLogin => getIsLogin();

  static String get language =>
      getLanguage(); //BoxStorage.getData(kLanguage) ?? "en";

  static bool get isArabic => getLanguage().toLowerCase() == "ar".toLowerCase();

  static bool get isBuyer => getIsBuyer();

  static bool get isStudent => getRole() == kStudent;

  static bool get isStaff => getRole() == kStaff;

  static bool get isFaculty => getRole() == kFaculty;

  // static LoginResults? get loginData => getLoginData();

  // static LoginResults? get locationData => getLoginData();

  //LoginResults.fromJson(BoxStorage.getData(PrefsKeys.loginData) ?? "{}");

  // static SignUpResults? get signupData => getSignUpData();

  static Future<void> setToken(String token) async {
    await prefs?.setString(kTokenData, token);
  }

  static Future<void> setRole(String role) async {
    doPrint("setrole $role $prefs");
    await prefs?.setString(kRole, role);

  }

  static String? getRole() {
    return prefs?.getString(kRole);
  }

  static Future<void> setFcmToken(String fcmToken) async {
    await prefs?.setString(kFcmTokenData, fcmToken);
  }

  static void setFaceData(String? predictedData) async {
    await prefs?.setString(kFaceData, predictedData.toString());
  }

  static String? getFaceData() {
    return prefs?.getString(kFaceData);
  }

  static String? getUserId() {
    return prefs?.getString(kUserId);
  }

  static Future<void> setCartCount(int count) async {
    await prefs?.setInt(kCartCount, count);
  }

  static Future<void> setUserId(String count) async {
    await prefs?.setString(kUserId, count);
  }

  static Future<void> setDeviceId(String id) async {
    await prefs?.setString(kDeviceId, id);
  }

  static String? getToken() {
    return prefs?.getString(kTokenData);
  }

  static int? getCartCount() {
    return prefs?.getInt(kCartCount);
  }

  static String? getFcmToken() {
    return prefs?.getString(kFcmTokenData);
  }

  static String? getDeviceId() {
    return prefs?.getString(kDeviceId);
  }

  static String? getProfileDialogTime() {
    return prefs?.getString(kProfileDialogTime);
  }

  static Future<void> setLanguage(String data) async {
    await prefs?.setString(kLanguage, data);
  }

  static Future<void> setProfileDialogTime(String date) async {
    await prefs?.setString(kProfileDialogTime, date);
  }

  static String getLanguage() {
    return prefs?.getString(kLanguage) ?? "en";
  }

  static bool getIsBuyer() {
    return prefs?.getBool(kIsBuyer) ?? true;
  }

  static Future<void> setIsLogin(bool isLogin) async {
    await prefs?.setBool(kIsLogin, isLogin);
  }

  static bool getIsLogin() {
    return prefs?.getBool(kIsLogin) ?? false;
  }

  static Future<bool?> setLoginData(String data) async {
    return await prefs?.setString(kLoginData, data);
  }

  static Future<bool?> setLocationData(String data) async {
    return await prefs?.setString(kLocationData, data);
  }

  // static LoginResults? getLoginData() {
  //   try {
  //     var data = prefs?.getString(kLoginData);
  //     if (data != null) {
  //       return LoginResults.fromJson(jsonDecode(data));
  //     } else {
  //       return null;
  //     }
  //   } catch (e) {
  //     doPrint(e);
  //     return null;
  //   }
  // }

  static Future<void> setSignUpData(String data) async {
    await prefs?.setString(kSignUp, data);
  }

  /*static User? getSignUpData() {
    try {
      var data = prefs?.getString(kSignUp);
      doPrint("$prefs $data");
      if (data != null) {
        return User.fromJson(jsonDecode(data));
      } else {
        return null;
      }
    } catch (e) {
      doPrint(e);
      return null;
    }
  }*/

  static bool isAccountDetailsSaved() {
    return (box.hasData(kEMAIL) && box.hasData(kPass));
  }

  static saveAccountDetails(String email, String password) {
    box.write(kEMAIL, email);
    box.write(kPass, password);
  }

  static HashMap getAccountDetails() {
    var hashmap = HashMap<String, String?>();
    hashmap[kEMAIL] = box.read(kEMAIL);
    hashmap[kPass] = box.read(kPass);
    return hashmap;
  }

  static init() async {
    prefs = await SharedPreferences.getInstance();
    doPrint("Prefs:init $prefs");
  }

  static Future<void> clearPrefs() async {
    try {
      await prefs?.clear();
    } catch (e) {
      doPrint(e);
    }
  }
}
