import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants/app_assets.dart';

import '../models/onboarding_model.dart';

class OnboardingController extends GetxController {
  var currentPage = 0.obs;
  late PageController pageController;

  final pages = <OnboardingModel>[
    OnboardingModel(
      image: AppAssets.ob1,
      title: "Joyful Bond\nWe’ve Got It All!",
      subtitle: "The child, dressed in a white outfit with a headband, raises one arm while smiling expressively.",
    ),
    OnboardingModel(
      image: AppAssets.ob2,
      title: "Healthy & Tasty",
      subtitle: "Nutritious meals your pet will absolutely love.",
    ),
    OnboardingModel(
      image: AppAssets.ob3,
      title: "Sibling Gaze",
      subtitle: "A baby in a light pink outfit with a headband lies beside an older child wearing a grey shirt",
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  void changePage(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
