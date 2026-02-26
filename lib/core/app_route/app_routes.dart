import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/features/auth/sign_in/view_models/cubit/sign_in_cubit.dart';
import 'package:pulse_care/features/auth/sign_in/views/screens/sign_in_screen.dart';
import 'package:pulse_care/features/auth/sign_up/view_models/cubit/sign_up_cubit.dart';
import 'package:pulse_care/features/auth/sign_up/views/screens/sign_up_screen.dart';
import 'package:pulse_care/features/on_boarding/views/screens/on_boarding_screen.dart';
import 'package:pulse_care/features/splash/views/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:pulse_care/core/app_route/route_names.dart';
import 'package:pulse_care/features/user/chatbot/view_models/cubit/chatbot_cubit.dart';
import 'package:pulse_care/features/user/chatbot/views/screens/chatbot_screen.dart';
import 'package:pulse_care/features/user/ecg_details/views/screens/ecg_details_screen.dart';
import 'package:pulse_care/features/user/ecg_history/views/screens/ecg_history_screen.dart';
import 'package:pulse_care/features/user/home/views/widgets/custom_header.dart';

import 'package:pulse_care/features/user/risk_details/views/screens/risk_details_screen.dart';

class AppRoutes {
  static Map<String, Widget Function(BuildContext)> routes =
      <String, WidgetBuilder>{
    RouteNames.splashScreen: (context) => const SplashScreen(),
    RouteNames.onBoardingScreen: (context) => const OnBoardingScreen(),
    //
    RouteNames.signUpScreen: (context) => BlocProvider(
          create: (context) => SignUpCubit(),
          child: const SignUpScreen(),
        ),
    //
    RouteNames.signInScreen: (context) => BlocProvider(
          create: (context) => SignInCubit(),
          child: const SignInScreen(),
        ),
    //
    RouteNames.riskDetailsScreen: (context) => const RiskDetailsScreen(),
    RouteNames.ecgDetailsScreen: (context) => const EcgDetailsScreen(),
    RouteNames.ecgHistoryScreen: (context) => const EcgHistoryScreen(),
    RouteNames.chatbotScreen: (context) => BlocProvider(
          create: (context) => ChatbotCubit(),
          child: const ChatbotScreen(),
        ),
  };
}
