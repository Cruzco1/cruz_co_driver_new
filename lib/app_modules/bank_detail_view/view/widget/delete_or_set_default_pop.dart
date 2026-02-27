import 'package:dropper/app_modules/bank_detail_view/controller/bank_controller.dart';
import 'package:dropper/app_modules/bank_detail_view/model/bank_model.dart';

import '../../../../utils/app_imports/app_imports.dart';

Future<void> deleteSetDefaultPopMenu(
    BuildContext context, Offset position,BankData bank) async {
  final theme = Theme.of(context);
  final RenderBox overlay =
  Overlay.of(context).context.findRenderObject() as RenderBox;
  BankController controller=Get.find();
  final String? selected = await showMenu<String>(
    context: context,
    color: theme.scaffoldBackgroundColor,
    position: RelativeRect.fromRect(
      Rect.fromLTWH(position.dx + 20, position.dy, 0, 0),
      Offset.zero & overlay.size,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    items: [
      PopupMenuItem<String>(
        value: 'default',
        child: AppText(
          text: 'set_default'.tr,
          size: AppDimensions.FONT_SIZE_14,
          fontWeight: FontWeight.w500,
          color: theme.textTheme.bodyLarge!.color!,
        ),
      ),
      PopupMenuItem<String>(
        value: 'delete',
        child: AppText(
          text: 'delete'.tr,
          size: AppDimensions.FONT_SIZE_14,
          fontWeight: FontWeight.w500,
          color: theme.textTheme.bodyLarge!.color!,
        ),
      ),
    ],
  );

  // if (selected != null) {
  //   switch (selected) {
  //     case 'default':
  //       await controller.setAsDefaultAPI(bank.id.toString());
  //       break;
  //     case 'delete':
  //       await controller.deleteItemAPI(bank.id.toString());
  //       break;
  //   }
  // }
}
