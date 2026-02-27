part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const initialRoute = _Paths.initialRoute;
  static const onboardScreen = _Paths.onboardScreen;
  static const dashBoard = _Paths.dashBoard;
  static const personalInfo = _Paths.personalInfo;
  static const notificationScreen = _Paths.notificationScreen;
  static const orderDetailView = _Paths.orderDetailView;
  static const noContactDelivery = _Paths.noContactDelivery;
  static const orderHistoryView = _Paths.orderHistoryView;
  static const earningsView = _Paths.earningsView;
  static const vehicleDetail = _Paths.vehicleDetail;
  // static const loginView = _Paths.loginView;
  // static const register = _Paths.register;
  static const selectVehicle = _Paths.selectVehicle;
  // static const getUserInformation = _Paths.getUserInformation;
  static const addDocuments = _Paths.addDocuments;
  static const vehicleInformation = _Paths.vehicleInformation;
  // static const addPhoneView = _Paths.addPhoneView;
  // static const otpView = _Paths.otpView;
  static const addImages = _Paths.addImages;
  static const registerSuccess = _Paths.registerSuccess;
  static const addPasswordView = _Paths.addPasswordView;
  static const userSignatureView = _Paths.userSignatureView;
  static const driverSignatureView = _Paths.driverSignatureView;
  static const orderFlowView = _Paths.orderFlowView;
  static const foodOrderFlow = _Paths.foodOrderFlow;
  static const foodCompleteOrder = _Paths.foodCompleteOrder;


  static const mainAuthScreen = _Paths.mainAuthScreen;
  static const otpScreen = _Paths.otpScreen;
  static const addAdditionalDetail = _Paths.addAdditionalDetail;
  static const signUpScreen = _Paths.signUpScreen;
  static const loginScreen = _Paths.loginScreen;
  static const phoneNumberScreen = _Paths.phoneNumberScreen;
  static const driverAddressScreen = _Paths.driverAddressScreen;
  static const searchAddAddress = _Paths.searchAddAddress;
  static const bankDetailView = _Paths.bankDetailView;
}

abstract class _Paths {
  _Paths._();

  static const initialRoute = '/';
  static const onboardScreen = '/onboardScreen';
  static const dashBoard = '/dashBoard';
  static const personalInfo = '/personalInfo';
  static const notificationScreen = '/notificationScreen';
  static const orderDetailView = '/orderDetailView';
  static const noContactDelivery = '/noContactDelivery';
  static const orderHistoryView = '/orderHistoryView';
  static const earningsView = '/earningsView';
  static const vehicleDetail = '/vehicleDetail';

  // static const loginView = '/loginView';
  // static const register = '/register';
  static const selectVehicle = '/selectVehicle';
  // static const getUserInformation = '/getUserInformation';
  static const addDocuments = '/addDocuments';
  static const vehicleInformation = '/vehicleInformation';
  // static const addPhoneView = '/addPhoneView';
  // static const otpView = '/otpView';
  static const addImages = '/addImages';
  static const registerSuccess = '/registerSuccess';
  static const addPasswordView = '/addPasswordView';
  static const userSignatureView = '/userSignatureView';
  static const driverSignatureView = '/driverSignatureView';
  static const orderFlowView = '/orderFlowView';
  static const foodOrderFlow = '/foodOrderFlow';
  static const foodCompleteOrder = '/foodCompleteOrder';

  static const mainAuthScreen = '/mainAuthScreen';
  static const otpScreen = '/otpScreen';
  static const addAdditionalDetail = '/addAdditionalDetail';
  static const signUpScreen = '/signUpScreen';
  static const loginScreen = '/loginScreen';
  static const phoneNumberScreen = '/phoneNumberScreen';
  static const driverAddressScreen = '/driverAddressScreen';
  static const searchAddAddress = '/searchAddAddress';
  static const bankDetailView = '/bankDetailView';
}
