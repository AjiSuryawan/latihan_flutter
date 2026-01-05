import 'package:get/route_manager.dart';
import 'package:latihan_flutter/bindings/LoginBinding.dart';
import 'package:latihan_flutter/bindings/detail_bidning.dart';
import 'package:latihan_flutter/bindings/football_binding.dart';
import 'package:latihan_flutter/bindings/kalkulator_binding.dart';
import 'package:latihan_flutter/pages/FootballDetailPage.dart';
import 'package:latihan_flutter/pages/kalkulator_page.dart';
import 'package:latihan_flutter/pages/login_page.dart';
import 'package:latihan_flutter/routes/routes.dart';

class Pages {
  // list of page yang mengkoneksikan controller, page, dan binding
  static final pages = [
    GetPage(
        name: Routes.kalkulator,
        page: () => KalkulatorPage(),
        binding: KalkulatorBinding()),
    GetPage(
        name: Routes.login, page: () => LoginPage(), binding: LoginBinding()),
    GetPage(
        name: Routes.footballdetail,
        page: () => Footballdetailpage(),
        binding: DetailBidning()),
    // add more pages here
  ];
}
