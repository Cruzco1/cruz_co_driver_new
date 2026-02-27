import '../../../utils/app_imports/app_imports.dart';

Widget scrollableBottomSheet(
    {Widget? widget,
    double maxHeight = 0.9,
    double minHeight = 0.3,
    double initialHeight = 0.3}) {
  return NotificationListener<ScrollNotification>(
    child: DraggableScrollableSheet(
      initialChildSize: initialHeight,
      minChildSize: minHeight,
      maxChildSize: maxHeight,
      builder: (BuildContext context, ScrollController scrollController) {
        return SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SingleChildScrollView(
                controller: scrollController,
                child: Container(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: AppBorderRadius.BORDER_RADIUS_12),
                  child: Padding(
                    padding: AppPaddings.defaultPadding,
                    child: widget,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

Widget topBottomSheetLine() {
  return Align(
    alignment: Alignment.center,
    child: Container(
      height: 3,
      width: 50,
      decoration: BoxDecoration(
          color: AppColors.PRIMARY_COLOR,
          borderRadius: AppBorderRadius.BORDER_RADIUS_05),
    ),
  );
}
