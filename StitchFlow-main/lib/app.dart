import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/features/auth/presentation/pages/forgot_page.dart';
import 'package:stitchflow/features/auth/presentation/pages/login_page.dart';
import 'package:stitchflow/features/auth/presentation/pages/reset_password_page.dart';
import 'package:stitchflow/features/auth/presentation/pages/signup_page.dart';
import 'package:stitchflow/features/auth/presentation/pages/splash_page.dart';
import 'package:stitchflow/features/customers/presentation/pages/customer_details_page.dart';
import 'package:stitchflow/features/home/presentation/pages/shell_page.dart';
import 'package:stitchflow/features/orders/presentation/pages/new_order_page.dart';
import 'package:stitchflow/features/orders/presentation/pages/receipt_page.dart';
import 'package:stitchflow/features/customers/presentation/pages/add_customer_page.dart';

class StitchFlowApp extends StatelessWidget {
  const StitchFlowApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'StitchFlow',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: C.sd),
          scaffoldBackgroundColor: Colors.white,
          textTheme: GoogleFonts.dmSansTextTheme(),
          appBarTheme: AppBarTheme(backgroundColor: Colors.white, elevation: 0, scrolledUnderElevation: 0, titleTextStyle: serif(16)),
        ),
        initialRoute: Routes.splash,
        routes: {
          Routes.splash: (_) => const SplashPage(),
          Routes.login: (_) => const LoginPage(),
          Routes.signup: (_) => const SignupPage(),
          Routes.forgot: (_) => const ForgotPage(),
          Routes.reset: (_) => const ResetPasswordPage(),
          Routes.home: (_) => const ShellPage(),
          Routes.newOrder: (_) => const NewOrderPage(),
          Routes.receipt: (_) => const ReceiptPage(),
          Routes.customer: (_) => const CustomerDetailsPage(),
          Routes.addCustomer: (_) => const AddCustomerPage(),
        },
      );
}
