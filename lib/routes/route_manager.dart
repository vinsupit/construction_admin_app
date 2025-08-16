import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/screens/Accounts/ui/add_pettycashscreen.dart';
import 'package:construction_admin/screens/Purchase/ui/purchase_and_stock_page.dart';
import 'package:construction_admin/screens/Site%20Stocks/ui/view_history.dart';
import 'package:construction_admin/screens/authentication/forgot_password/ui/change_password_page.dart';
import 'package:construction_admin/screens/authentication/forgot_password/ui/mobile_no_page.dart';
import 'package:construction_admin/screens/authentication/forgot_password/ui/otp_page.dart';
import 'package:construction_admin/screens/authentication/forgot_pin/ui/change_pin_page.dart';
import 'package:construction_admin/screens/authentication/forgot_pin/ui/pin_mobile_no_page.dart';
import 'package:construction_admin/screens/authentication/forgot_pin/ui/pin_otp_page.dart';
import 'package:construction_admin/screens/authentication/login/ui/login_page.dart';
import 'package:construction_admin/screens/authentication/pin/ui/pin_page.dart';
import 'package:construction_admin/screens/bottom_nav/ui/bottom_nav_page.dart';
import 'package:construction_admin/screens/payment/ui/add_payment_page.dart';
import 'package:construction_admin/screens/payment/ui/payment_page.dart';
import 'package:construction_admin/screens/splash_screen/splash_screen_page.dart';
import 'package:flutter/material.dart';



class InstantPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  InstantPageRoute({required this.page})
      : super(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return child;
    },
  );
}


class RouteManager {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case ConstructionAdminRoutes.splashRoute:
        return InstantPageRoute(page: const SplashScreen());
      case ConstructionAdminRoutes.loginRoute:
        return InstantPageRoute(page: const LoginPage());
      case ConstructionAdminRoutes.passwordMobileNoRoute:
        return InstantPageRoute(page: const MobileNoPage());
      case ConstructionAdminRoutes.passwordOtpRoute:
        return InstantPageRoute(page: const OtpPage());
      case ConstructionAdminRoutes.changePasswordRoute:
        final args = settings.arguments as Map<String, dynamic>;
        final mobileNo = args['mobileNo'] as String;
        return InstantPageRoute(page: ChangePassword(mobileNo: mobileNo));
      case ConstructionAdminRoutes.pinMobileNoRoute:
        return InstantPageRoute(page: const PinMobileNoPage());
      case ConstructionAdminRoutes.pinOtpRoute:
        return InstantPageRoute(page: const PinOtpPage());
      case ConstructionAdminRoutes.changePinRoute:
        final args = settings.arguments as Map<String, dynamic>;
        final mobileNo = args['mobileNo'] as String;
        return InstantPageRoute(page: ChangePin(mobileNo: mobileNo));
      case ConstructionAdminRoutes.pinRoute:
        return InstantPageRoute(page: const PinPage());
      case ConstructionAdminRoutes.bottomNavBarRoute:
        return InstantPageRoute(page:  const BottomNavigationBarPage());
      case ConstructionAdminRoutes.purchaseAndStockRoute:
        final args = settings.arguments as Map<String, dynamic>;
        final projectId = args['projectId'] as String;
        return InstantPageRoute(page: PurchaseAndStockPage(projectId: projectId,));
      case ConstructionAdminRoutes.addPettyCashRoute:
        return InstantPageRoute(page: const AddPettyCash());
      case ConstructionAdminRoutes.siteStocksViewHistoryRoute:
        return InstantPageRoute(page: const ViewHistory());
      case ConstructionAdminRoutes.paymentRoute:
        final args = settings.arguments as Map<String, dynamic>;
        final projectId = args['projectId'] as String;
        return InstantPageRoute(page:  PaymentPage(projectId: projectId,));
      case ConstructionAdminRoutes.addPaymentRoute:
        final args = settings.arguments as Map<String, dynamic>;
        final projectId = args['projectId'] as String;
        return InstantPageRoute(page:  AddPaymentPage(projectId: projectId,));
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Unknown Route')),
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}


