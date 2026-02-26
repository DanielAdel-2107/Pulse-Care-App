// ignore_for_file: deprecated_member_use
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/app_route/app_routes.dart';
import 'package:pulse_care/core/app_route/route_names.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/features/auth/sign_in/view_models/cubit/sign_in_cubit.dart';
import 'package:pulse_care/features/auth/sign_in/views/screens/sign_in_screen.dart';
import 'package:pulse_care/features/splash/views/screens/splash_screen.dart';
import 'package:pulse_care/features/user/home/views/screens/home_screen.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        SizeConfig.init(context);
        return MaterialApp(
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          builder: DevicePreview.appBuilder,
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.kBackgroundColor,
          ),
          useInheritedMediaQuery: true,
          routes: AppRoutes.routes,
          // initialRoute: RouteNames.splashScreen,
          home: BlocProvider(
            create: (context) => SignInCubit(),
            child: HomeScreen(),
          ),
        );
      },
    );
  }
}
