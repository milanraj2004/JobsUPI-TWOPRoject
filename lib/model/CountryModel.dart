/// code : "AD"
/// label : "Andorra"
/// phone : "376"
/// phoneLength : 6
//
class CountryModel {
  CountryModel({
    this.code,
    this.label,
    this.phone,
    this.phoneLength,
  });

  CountryModel.fromJson(dynamic json) {
    code = json['code'];
    label = json['label'];
    phone = json['phone'];
    phoneLength = json['phoneLength'];
  }

  String? code;
  String? label;
  String? phone;
  num? phoneLength;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['label'] = label;
    map['phone'] = phone;
    map['phoneLength'] = phoneLength;
    return map;
  }
}
