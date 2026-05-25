import 'package:get/get.dart';
import '../../presentation/dashboard/dashboard_page.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: '/dashboard',
      page: () => DashboardPage(),
    ),
  ];
}