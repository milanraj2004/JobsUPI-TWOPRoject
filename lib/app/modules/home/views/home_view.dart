import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
final homeController = Get.put(HomeController());

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Black background
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Jobs', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Obx(() {
        final controller = Get.put(HomeController());
        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: controller.jobs.length,
          itemBuilder: (context, index) {
            final job = controller.jobs[index];
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(job.title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(job.company,
                      style: const TextStyle(
                          color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 6),
                  Text(job.location,
                      style: const TextStyle(
                          color: Colors.grey, fontSize: 13)),
                  if (job.salaryRange != null) ...[
                    const SizedBox(height: 6),
                    Text(job.salaryRange!,
                        style: const TextStyle(
                            color: Colors.greenAccent,
                            fontWeight: FontWeight.w500)),
                  ]
                ],
              ),
            );
          },
          separatorBuilder: (_, __) => const SizedBox(height: 12),
        );
      }),
    );
  }
}
