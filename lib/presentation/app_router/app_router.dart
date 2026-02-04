import 'dart:developer';
import 'dart:async';


import 'package:flutter/widgets.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../features/account/presentation/views/account_view.dart';
import '../features/auth/auth.dart';
import '../features/home/presentation/views/home_view.dart';
import '../features/message/presentation/views/message_view.dart';
import '../features/search/presentation/views/search_view.dart';
import '../layouts/auth_layout.dart';
import '../layouts/home_layout.dart';
import '../shared/widgets/page_not_fount.dart';



part 'router.dart';
part 'app_route.dart';
part 'stream_to_listenable.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AppRouter{
  // landing
  static const AppRoute home              = AppRoute( path: '/' );
  static const AppRoute notFound          = AppRoute( parent: home, path: 'page-not-found' );
  
  static const AppRoute account           = AppRoute( path: '/account' );
  static const AppRoute messages          = AppRoute( path: '/messages' );
  static const AppRoute search            = AppRoute( path: '/search' );


  // Auth router
  static const AppRoute auth              = AppRoute( path: '/auth', );
  static const AppRoute loginWithEmail    = AppRoute( parent: auth, path: 'login-with-email' );
  static const AppRoute onboarding        = AppRoute( parent: auth, path: 'onboarding' );
  static const AppRoute otp               = AppRoute( parent: auth, path: 'otp' );
  static const AppRoute loginWithPhone    = AppRoute( parent: auth, path: 'login-with-phone' );
  static const AppRoute registerWithEmail = AppRoute( parent: auth, path: 'register' );
  static const AppRoute registerWithPhone = AppRoute( parent: auth, path: 'register-with-phone' );
  static const AppRoute forgotPassword    = AppRoute( parent: auth, path: 'forgot-password' );

  static final AppRouter _instance = AppRouter._internal();
  
  static bool _isInitialized = false;
  late final GoRouter router;
  // -----------------------------------------------------
  AppRouter._internal();
  // -----------------------------------------------------

  factory AppRouter( List<Stream> refreshListenables ) {
    if ( !_isInitialized ) {
      _instance.router = createRouter( refreshListenables );
      _isInitialized = true;
    }

    return _instance;
  }
  
  // -----------------------------------------------------
  static BuildContext get context => _instance.router.configuration.navigatorKey.currentContext!;
  // -----------------------------------------------------
  static AppRouter get instance => _instance;
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~