import '../../../Utils/app_imports/app_imports.dart';
import '../model/statistics_model.dart';

class StatisticsController extends GetxController {
  final RxList<StatisticsModel> statisticsList = <StatisticsModel>[].obs;

  @override
  void onInit() {
    loadStatistics();
    super.onInit();
  }

  void loadStatistics() {
    statisticsList.assignAll([
      StatisticsModel(
        information: "4.64",
        title: "Customer Rating",
        description: "Based on last 100 delivery ratings",
        color: Colors.orange,
      ),
      StatisticsModel(
        information: "56%",
        title: "Acceptance Rate",
        description: "Based on last 100 delivery opportunities",
        color: Colors.orange,
      ),
      StatisticsModel(
        information: "88%",
        title: "Completion Rate",
        description: "Based on last 100 deliveries accepted",
        color: Colors.orange,
      ),
      StatisticsModel(
        information: "75%",
        title: "On time or early",
        description: "",
        color: Colors.red,
      ),
      StatisticsModel(
        information: "2000",
        title: "Lifetime Deliveries",
        description: "Every delivery you've completed",
        color: Colors.black,
      ),
    ]);
  }
}
