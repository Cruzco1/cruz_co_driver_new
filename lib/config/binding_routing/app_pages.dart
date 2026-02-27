// import 'package:dropper/app_modules/auth/view/login/enter_phone_screen.dart';
// import 'package:dropper/app_modules/auth/view/login/login.dart';
// import 'package:dropper/app_modules/auth/view/login/otp_screen.dart';
// import 'package:dropper/app_modules/auth/view/register/add_documents.dart';
// import 'package:dropper/app_modules/notification/view/notification_screen.dart';
// import 'package:dropper/app_modules/personal_info/view/personal_info_screen.dart';
// import 'package:dropper/app_modules/vehicle_detail/view/vehicle_detail_view.dart';
// import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:dropper/app_modules/auth/view/add_address_screen/driver_address_screen.dart';
import 'package:dropper/app_modules/auth/view/add_personal_info/add_personal_info_screen.dart';
import 'package:dropper/app_modules/auth/view/auth_screen.dart';
import 'package:dropper/app_modules/auth/view/login/login_screen.dart';
import 'package:dropper/app_modules/auth/view/register/phone_number_screen.dart';
import 'package:dropper/app_modules/auth/view/register/add_driver_vehicle.dart';
import 'package:dropper/app_modules/bank_detail_view/view/bank_detail_view.dart';
import 'package:dropper/utils/search_address/view/search_add_address.dart';
import 'package:get/get.dart';


import '../../app_modules/auth/view/otp_screen/otp_screen.dart';

import '../../app_modules/auth/view/register/register_success.dart';
import '../../app_modules/auth/view/register/sign_up_screen.dart';

import '../../app_modules/dashboard/dashboard.dart';
import '../../app_modules/dashboard/view/order/view/food_complete_order.dart';
import '../../app_modules/dashboard/view/order/view/food_order_flow.dart';
import '../../app_modules/notification/view/notification_screen.dart';
import '../../app_modules/onboard_screens/view/onboard_screen.dart';
import '../../app_modules/order_history/view/order_history_view.dart';
import '../../app_modules/personal_info/view/personal_info_screen.dart';
import '../../app_modules/vehicle_detail/view/vehicle_detail_view.dart';
import '../../utils/app_imports/app_imports.dart';
import 'app_bindings.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initialRoute = Routes.initialRoute;

  // static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.initialRoute,
      transition: Transition.rightToLeft,
      page: () => const SplashScreenView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.onboardScreen,
      transition: Transition.rightToLeft,
      page: () => const OnboardScreen(),
      binding: IntroductionAnimationBinding(),
    ),
    GetPage(
      name: _Paths.dashBoard,
      transition: Transition.rightToLeft,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    // GetPage(
    //   name: _Paths.orderDetailView,
    //   transition: Transition.rightToLeft,
    //    page: () => OrderDetailView(),
    //   binding: OrderDetailBinding(),
    // ),
    GetPage(
      name: _Paths.personalInfo,
      transition: Transition.rightToLeft,
      page: () => PersonalInfo(),
      binding: PersonalInfoBinding(),
    ),
    GetPage(
      name: _Paths.notificationScreen,
      transition: Transition.rightToLeft,
      page: () => const NotificationScreen(),
      binding: NotificationBinding(),
    ),
    // GetPage(
    //   name: _Paths.noContactDelivery,
    //   transition: Transition.rightToLeft,
    //   page: () => NoContactDeliveryView(),
    //   binding: NoContactBinding(),
    // ),
    GetPage(
      name: _Paths.orderHistoryView,
      transition: Transition.rightToLeft,
      page: () => OrderHistoryView(),
      binding: OrderHistoryBinding(),
    ),

    GetPage(
      name: _Paths.vehicleDetail,
      transition: Transition.rightToLeft,
      page: () => const VehicleDetailView(),
      binding: VehicleDetailBinding(),
    ),

    GetPage(
      name: _Paths.loginScreen,
      transition: Transition.rightToLeft,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.signUpScreen,
      transition: Transition.rightToLeft,
      page: () => const SignUpScreen(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.phoneNumberScreen,
      transition: Transition.rightToLeft,
      page: () =>  PhoneNumberScreen(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.driverAddressScreen,
      transition: Transition.rightToLeft,
      page: () =>  DriverAddressScreen(),
      binding: RegisterBinding(),
    ),
    // GetPage(
    //   name: _Paths.selectVehicle,
    //   transition: Transition.rightToLeft,
    //   page: () => const SelectVehicle(),
    //   binding: SelectVehicleBinding(),
    // ),
    // GetPage(
    //   name: _Paths.getUserInformation,
    //   transition: Transition.rightToLeft,
    //   page: () => const GetUserInformationView(),
    //   binding: GetInformationBinding(),
    // ),
    // GetPage(
    //   name: _Paths.addDocuments,
    //   transition: Transition.rightToLeft,
    //   page: () => const AddDocuments(),
    //   binding: AddUserDocumentsBinding(),
    // ),
    GetPage(
      name: _Paths.vehicleInformation,
      transition: Transition.rightToLeft,
      page: () => AddVehicleScreen(),
      binding: VehicleInformationBinding(),
    ),
    // GetPage(
    //   name: _Paths.addPhoneView,
    //   transition: Transition.rightToLeft,
    //   page: () => const EnterPhoneView(),
    //   binding: AddPhoneNumberBinding(),
    // ),
    // GetPage(
    //   name: _Paths.otpView,
    //   transition: Transition.rightToLeft,
    //   page: () => const OtpView(),
    //   binding: OtpBinding(),
    // ),
    // GetPage(
    //   name: _Paths.addImages,
    //   transition: Transition.rightToLeft,
    //   page: () => AddImage(),
    //   binding: AddImageBinding(),
    // ),

    GetPage(
      name: _Paths.bankDetailView,
      transition: Transition.rightToLeft,
      page: () =>  BankDetailView(),
      binding: BankBinding(),
    ),

    GetPage(
      name: _Paths.registerSuccess,
      transition: Transition.rightToLeft,
      page: () => RegisterSuccessView(),
      binding: RegisterSuccessBinding(),
    ),
    // GetPage(
    //   name: _Paths.addPasswordView,
    //   transition: Transition.rightToLeft,
    //   page: () => AddPasswordView(),
    //   binding: AddPasswordBinding(),
    // ),
    // GetPage(
    //   name: _Paths.userSignatureView,
    //   transition: Transition.rightToLeft,
    //   page: () => UserSignatureView(),
    //   binding: UserSignatureBinding(),
    // ),
    // GetPage(
    //   name: _Paths.driverSignatureView,
    //   transition: Transition.rightToLeft,
    //   page: () => DriverSignatureView(),
    //   binding: DriverSignatureBinding(),
    // ),
    // GetPage(
    //   name: _Paths.orderFlowView,
    //   transition: Transition.rightToLeft,
    //   page: () => const OrderFlowView(),
    //   binding: OrderFlowBinding(),
    // ),
    GetPage(
      name: _Paths.foodOrderFlow,
      transition: Transition.rightToLeft,
      page: () => FoodOrderFlow(),
      binding: FoodOrderFlowBinding(),
    ),
    GetPage(
      name: _Paths.foodCompleteOrder,
      transition: Transition.rightToLeft,
      page: () => FoodCompleteOrder(),
      binding: FoodOrderCompleteBinding(),
    ),

    GetPage(
      name: _Paths.mainAuthScreen,
      transition: Transition.rightToLeft,
      page: () => const MainAuthScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.otpScreen,
      transition: Transition.rightToLeft,
      page: () => const OtpScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.addAdditionalDetail,
      transition: Transition.rightToLeft,
      page: () => const AddAdditionalDetail(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.searchAddAddress,
      transition: Transition.rightToLeft,
      page: () =>  SearchAddAddress(),
      binding: LoginBinding(),
    ),


  ];
}
