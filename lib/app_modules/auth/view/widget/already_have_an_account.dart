
import '../../../../utils/app_imports/app_imports.dart';

alreadyHaveOrNotWidget({
  String? text,
  String? authText,
  VoidCallback? onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppText(
          text: text!,
          color: AppColors.PRIMARY_COLOR,
        ),
        hSizedBox(width: 05),
        AppText(
          text: authText!,
          color: AppColors.PRIMARY_COLOR,
          fontWeight: FontWeight.w600,
        ),
      ],
    ),
  );
}
