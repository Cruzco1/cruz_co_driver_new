// import 'package:dropper/app_modules/auth/controller/auth_controller.dart';
// import 'package:dropper/app_modules/notification/controller/notification_controller.dart';
// import 'package:dropper/app_modules/order_detail/controller/order_detail_controller.dart';
// import 'package:dropper/app_modules/personal_info/controller/personal_info_controller.dart';
// import 'package:dropper/app_modules/vehicle_detail/controller/vehicle_detail_controller.dart';
import 'package:dropper/app_modules/bank_detail_view/controller/bank_controller.dart';
import 'package:dropper/utils/search_address/controller/search_location_controller.dart';
import 'package:get/get.dart';

import '../../app_modules/auth/controller/auth_controller.dart';
import '../../app_modules/dashboard/controller/dashboard_controller.dart';
import '../../app_modules/notification/controller/notification_controller.dart';
import '../../app_modules/onboard_screens/controller/onboard_controller.dart';
import '../../app_modules/order_detail/controller/order_detail_controller.dart';
import '../../app_modules/personal_info/controller/personal_info_controller.dart';
import '../../app_modules/vehicle_detail/controller/vehicle_detail_controller.dart';
import '../../utils/app_imports/app_imports.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
          () => AuthController(),
    );
  }
}

class IntroductionAnimationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardController>(
      () => OnboardController(),
    );
  }
}

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(
      () => DashboardController(),
    );
  }
}

class PersonalInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalInfoController>(
      () => PersonalInfoController(),
    );
  }
}

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationController>(
      () => NotificationController(),
    );
  }
}

class OrderDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailController>(
      () => OrderDetailController(),
    );
  }
}

class NoContactBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailController>(
      () => OrderDetailController(),
    );
  }
}

class OrderHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(
      () => DashboardController(),
    );
  }
}

class VehicleDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VehicleDetailController>(
      () => VehicleDetailController(),
    );
  }
}

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
    Get.lazyPut<SearchLocationController>(
      () => SearchLocationController(),
    );
  }
}
class BankBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BankController>(
      () => BankController(),
    );

  }
}

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}

class SelectVehicleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}

// class GetInformationBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut<AuthController>(
//       () => AuthController(),
//     );
//   }
// }

class AddUserDocumentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}

class VehicleInformationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}

class AddPhoneNumberBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}

class AddImageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}

class RegisterSuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}

class AddPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}

class UserSignatureBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailController>(
      () => OrderDetailController(),
    );
  }
}

class DriverSignatureBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailController>(
      () => OrderDetailController(),
    );
  }
}

class OrderFlowBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailController>(
      () => OrderDetailController(),
    );
  }
}

class FoodOrderFlowBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailController>(
      () => OrderDetailController(),
    );
  }
}

class FoodOrderCompleteBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailController>(
      () => OrderDetailController(),
    );
  }
}

class OrderDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailController>(
      () => OrderDetailController(),
    );
  }
}
