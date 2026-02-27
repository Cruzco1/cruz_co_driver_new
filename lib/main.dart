import 'package:dropper/app_modules/bank_detail_view/controller/bank_controller.dart';
import 'package:dropper/data/services/auth_services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'App/my_app.dart';
import 'config/firebase/fcm_notification.dart';
import 'data/services/permission/service_locator.dart';
import 'firebase_options.dart';
import 'utils/app_imports/app_imports.dart';
import 'utils/services/deep_link_service.dart';

final storageBox = GetStorage();
final BankController bankController = Get.put(BankController());
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await GetStorage.init();
  await bankController.initStripe();
  AuthService.instance.loadAuthModel();
  setupServiceLocator();
  await initializeDateFormatting();
  // - For Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await initMessaging();

  // Initialize deep link service
  DeepLinkService.instance.initialize();

  // checkInternetConnection();
  runApp(MyApp());
}
