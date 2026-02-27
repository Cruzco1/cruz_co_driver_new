import 'package:get/get.dart';

class FaqController extends GetxController {
  var isExpanded = false.obs;
  var selectedIndex = 0.obs;

  var faqsList = [
    {"question": "question1".tr, "answer": "answer1".tr},
    {"question": "question2".tr, "answer": "answer2".tr},
    {"question": "question3".tr, "answer": "answer3".tr},
    {"question": "question4".tr, "answer": "answer4".tr},
  ];
}
