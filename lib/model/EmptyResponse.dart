

class EmptyResponse {
  bool? error;
  int? errorCode;
  String? message;

  EmptyResponse({this.error, this.errorCode, this.message});

  EmptyResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    errorCode = json['error_code'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = error;
    data['error_code'] = errorCode;
    data['message'] = message;
    return data;
  }
}
