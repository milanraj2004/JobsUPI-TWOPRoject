class JobModel {
  final String title;
  final String company;
  final String location;
  final String? salaryRange;

  JobModel({
    required this.title,
    required this.company,
    required this.location,
    this.salaryRange,
  });
}
