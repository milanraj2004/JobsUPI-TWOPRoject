import 'package:get/get.dart';

class JobModel {
  String title;
  String company;
  String location;
  String? salaryRange;
  RxBool isApplied;

  JobModel({
    required this.title,
    required this.company,
    required this.location,
    this.salaryRange,
    bool applied = false,
  }) : isApplied = applied.obs;
}
