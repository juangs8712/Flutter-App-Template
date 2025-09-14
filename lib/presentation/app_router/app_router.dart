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
part 'route_path.dart';
part 'stream_to_listenable.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AppRouter{
  // static BuildContext get context => router.configuration.navigatorKey.currentContext!;

  static final AppRouter _instance = AppRouter._internal();

  // late final AuthBloc _authBloc;

  late final GoRouter router;

  // landing
  static const RoutePath home              = RoutePath( root: '/' );
  static const RoutePath notFound          = RoutePath( root: '/', path: 'page-not-found' );
  
  static const RoutePath account           = RoutePath( root: '/', path: 'account' );
  static const RoutePath messages          = RoutePath( root: '/', path: 'messages' );
  static const RoutePath search            = RoutePath( root: '/', path: 'search' );


  // Auth router
  static const RoutePath auth              = RoutePath( root: '/auth', );
  static final RoutePath loginWithEmail    = RoutePath( root: '${auth.route}/', path: 'login-with-email' );
  static final RoutePath onboarding        = RoutePath( root: '${auth.route}/', path: 'onboarding' );
  static final RoutePath otp               = RoutePath( root: '${auth.route}/', path: 'otp' );
  static final RoutePath loginWithPhone    = RoutePath( root: '${auth.route}/', path: 'login-with-phone' );
  static final RoutePath registerWithEmail = RoutePath( root: '${auth.route}/', path: 'register' );
  static final RoutePath registerWithPhone = RoutePath( root: '${auth.route}/', path: 'register-with-phone' );
  static final RoutePath forgotPassword    = RoutePath( root: '${auth.route}/', path: 'forgot-password' );

  static bool _isInitialized     = false;
  // -----------------------------------------------------
  AppRouter._internal();
  // -----------------------------------------------------
  factory AppRouter(AuthBloc authBloc) {
    if ( !_isInitialized ) {
      _isInitialized = true;
      // _instance._authBloc = authBloc;
      _instance.router = _buildRouter( authBloc);
    }

    return _instance;
  }
  // -----------------------------------------------------
  static BuildContext get context => _instance.router.configuration.navigatorKey.currentContext!;
  // -----------------------------------------------------
  static AppRouter get instance => _instance;
  // -----------------------------------------------------
  Future<void> go( String location, { Object? extra } ) async {
    final context = router.configuration.navigatorKey.currentContext;

    if ( context == null ) {
      return Future.delayed(
        const Duration(milliseconds: 100),
        () => go(location, extra: extra),
      );
    }
    context.go( location, extra: extra );
  }
  // -----------------------------------------------------
  Future<T?> push<T>(String location, { Object? extra } ) async{
    final context = router.configuration.navigatorKey.currentContext;

    if ( context == null ) {
      return Future.delayed(
        const Duration(milliseconds: 100),
        () => push(location, extra: extra),
      );
    }
    return context.push<T>(location, extra: extra );
  }
  // -----------------------------------------------------
  Future<void> pop<T>(T? value) async {
    final context = router.configuration.navigatorKey.currentContext;
    if ( context == null ) {
      return Future.delayed(
        const Duration(milliseconds: 100),
        () => pop(value),
      );
    }
    if ( context.canPop() ) {
     context.pop(value);
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
