import 'package:dropper/app_modules/my_statistics/controller/statistics_controller.dart';
import 'package:dropper/app_modules/my_statistics/model/statistics_model.dart';

import '../../../Utils/app_imports/app_imports.dart';

class StatisticsView extends StatelessWidget {
  final StatisticsController controller = Get.put(StatisticsController());

  StatisticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('statistics'.tr),
          centerTitle: true,
        ),
        body: Obx(() {
          return ListView.builder(
              itemCount: controller.statisticsList.length,
              itemBuilder: (context, index) {
                final stats = controller.statisticsList;
                return _buildBoxInformation(stats[index]);
              });
        }));
  }

  Widget _buildBoxInformation(StatisticsModel statistics) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            statistics.information.toString(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: statistics.color ?? Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                statistics.title ?? '',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
          if ((statistics.description ?? '').isNotEmpty)
            Text(
              statistics.description!,
              style: const TextStyle(color: Colors.grey),
            ),
          SizedBox(
            height: 10.0,
          ),
          Container(
            height: 1,
            width: Get.width - 15,
            color: AppColors.GRAY.withAlpha(50),
          )
        ],
      ),
    );
  }
}
