import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/onboarding_controller.dart';
import '../../bindings/onboarding_indicator.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {

                  Get.offAllNamed('/signin');
                },
                child: const Text(
                  "Skip",
                  style: TextStyle(
                    color: Colors.teal,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: controller.changePage,
                itemCount: controller.pages.length,
                itemBuilder: (context, index) {
                  final page = controller.pages[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        page.image,
                        width: MediaQuery.of(context).size.width,
                        height: 350,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        page.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          page.subtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Obx(() => Row(
                    children: List.generate(
                      controller.pages.length,
                          (index) => Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: OnboardingIndicator(
                          isActive: index == controller.currentPage.value,
                        ),
                      ),
                    ),
                  )),


                  Obx(() {
                    bool isLast = controller.currentPage.value == controller.pages.length - 1;
                    return ElevatedButton(
                      onPressed: () {
                        if (isLast) {
                          Get.offAllNamed('/signin');
                        } else {
                          controller.nextPage();
                        }
                      },
                      style: ElevatedButton.styleFrom(

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: const BorderSide(color: Colors.teal),
                      ),
                      child: Text(isLast ? "Finish" : "Next",style: TextStyle(color: Colors.teal),),
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 30),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () => Get.toNamed('/signup'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: const BorderSide(color: Colors.teal),

                    ),
                    child: const Text("Create Account", style: TextStyle(fontSize: 16, color: Colors.teal)),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => Get.toNamed('/signin'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: const BorderSide(color: Colors.teal),
                    ),
                    child: const Text("Sign In", style: TextStyle(fontSize: 16, color: Colors.teal)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
