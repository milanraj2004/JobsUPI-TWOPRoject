import 'package:get/get.dart';
import '../Model/JobModel.dart';

class HomeController extends GetxController {
  RxList<JobModel> jobs = <JobModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchJobs();
  }

  void fetchJobs() {
    jobs.value = [
      JobModel(
        title: "Flutter Developer",
        company: "JOBS UPI",
        location: "Gurgaon",
        salaryRange: "₹8–12 LPA",
      ),
      JobModel(
        title: "Backend Developer",
        company: "Jobs UPI",
        location: "Gurgaon",
      ),
      JobModel(
        title: "UI/UX Designer",
        company: "Jobs UPI",
        location: "Gurgaon",
        salaryRange: "₹6–10 LPA",
      ),
      JobModel(
        title: "QA Engineer",
        company: "TCS",
        location: "Pune",
      ),
    ];
  }

  void applyJob(int index) {
    jobs[index].isApplied.value = true;
  }
}
