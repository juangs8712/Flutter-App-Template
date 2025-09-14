part of 'app_router.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'shell');

    bool isNativeSplashRemoved = false;
// -----------------------------------------------------
GoRouter _buildRouter( AuthBloc authBloc ) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRouter.auth.route,
    // El StreamToListenable permite que el router se reconstruya cuando el estado de autenticación cambia.
    // Aqui se pueden agregar otros bloc o streams que se necesiten para actualizar el router.
    // refreshListenable: StreamToListenable([authBloc.stream]),

    errorBuilder: (context, state) {
      log(state.uri.toString());
      log(state.error.toString());
      return const PageNotFound();
    },
    refreshListenable: StreamToListenable([
      authBloc.stream,
    ]),
    routes: <RouteBase>[
      ShellRoute(
          navigatorKey: _shellNavigatorKey,

          // ****************************************************
          // *** Redirect ***
          // ****************************************************
          redirect: (context, state) {
            final authState = context.read<AuthBloc>().state;
            if ( authState.isAuthUnauthenticated ) {
              if ( !(state.fullPath?.contains( AppRouter.auth.route) ?? false)) {
                return AppRouter.auth.route;
              }
            }
            return null;
          },

          // ****************************************************
          // *** Builder ***
          // ****************************************************
          builder: (context, state, child) {
            return BlocBuilder<AuthBloc, AuthState>(
              builder: (context, authState) {
                log('AuthState: ${authState.authStatus} ${DateTime.now().toIso8601String()} ${state.fullPath}');
                if ( state.fullPath?.contains( AppRouter.auth.route) ?? false) {
                  return AuthLayout(child: child);
                }
                return HomeLayout(child: child);
              },
            );
          },

          // ****************************************************
          // *** Routes definition ***
          // ****************************************************
          routes: [
            // ****************************************************
            // *** Auth Routes ***
            // ****************************************************
            GoRoute(
              path: AppRouter.auth.route,
              pageBuilder: (context, state) {
                return _translateAnimationPageBuilder(
                  context,
                  state: state,
                  from: TransitionDirection.bottom,
                  child: const LoadingSessionView(),
                );
              },
              routes: [
                // Login with Email Route
                GoRoute(
                  path: AppRouter.loginWithEmail.path,
                  pageBuilder: (context, state) {
                    return _translateAnimationPageBuilder(
                      context,
                      state: state,
                      from: TransitionDirection.bottom,
                      child: const LoginWithEmailView(),
                    );
                  },
                ),

                // Onboarding Route
                GoRoute(
                  path: AppRouter.onboarding.path,
                  pageBuilder: (context, state) {
                    return _translateAnimationPageBuilder(
                      context,
                      state: state,
                      from: TransitionDirection.bottom,
                      child: const OnboardingView(),
                    );
                  },
                ),

                // Login with Phone Route
                GoRoute(
                  path: AppRouter.loginWithPhone.path,
                  pageBuilder: (context, state) {
                    return _translateAnimationPageBuilder(
                      context,
                      state: state,
                      from: TransitionDirection.bottom,
                      child: const LoginWithPhoneView(),
                    );
                  },
                ),

                // Otp Route
                GoRoute(
                  path: AppRouter.otp.path,
                  pageBuilder: (context, state) {
                    return _translateAnimationPageBuilder(
                      context,
                      state: state,
                      from: TransitionDirection.bottom,
                      child: const OtpView(),
                    );
                  },
                ),

                // Register with Email Route
                GoRoute(
                  path: AppRouter.registerWithEmail.path,
                  pageBuilder: (context, state) {
                    return _translateAnimationPageBuilder(
                      context,
                      state: state,
                      from: TransitionDirection.bottom,
                      child: const RegisterWithEmailView(),
                    );
                  },
                ),

                // Register with phone Route
                GoRoute(
                  path: AppRouter.registerWithPhone.path,
                  pageBuilder: (context, state) {
                    return _translateAnimationPageBuilder(
                      context,
                      state: state,
                      from: TransitionDirection.bottom,
                      child: const RegisterWithPhoneView(),
                    );
                  },
                ),

                // Forgot password Route
                GoRoute(
                  path: AppRouter.forgotPassword.path,
                  pageBuilder: (context, state) {
                    return _translateAnimationPageBuilder(
                      context,
                      state: state,
                      from: TransitionDirection.bottom,
                      child: const ForgotPasswordView(),
                    );
                  },
                ),

              ]
            ),


            // ****************************************************
            // *** Landing routes ***
            // ****************************************************
            // home route
            GoRoute(
              path: AppRouter.home.route,
              pageBuilder: (context, state) {
                return _translateAnimationPageBuilder(
                  context,
                  state: state,
                  from: TransitionDirection.bottom,
                  child: const HomeView(),
                );
              },
              routes: [
                // Page Not Found
                GoRoute(
                  path: AppRouter.notFound.path,
                  builder: (context, state) => const PageNotFound(),
                ),
              ],
            ),

            // Account
            GoRoute(
              path: AppRouter.account.route,
              pageBuilder: (context, state) {
                return _translateAnimationPageBuilder(
                  context,
                  state: state,
                  from: TransitionDirection.bottom,
                  child: const AccountView(),
                );
              },
            ),

            // Messages
            GoRoute(
              path: AppRouter.messages.route,
              pageBuilder: (context, state) {
                return _translateAnimationPageBuilder(
                  context,
                  state: state,
                  from: TransitionDirection.bottom,
                  child: const MessageView(),
                );
              },
            ),

            // Search
            GoRoute(
              path: AppRouter.search.route,
              pageBuilder: (context, state) {
                return _translateAnimationPageBuilder(
                  context,
                  state: state,
                  from: TransitionDirection.bottom,
                  child: const SearchView(),
                );
              },
            ),
          ]),
    ],
  );
}
// -----------------------------------------------------
/// Esta función devuelve un [ CustomTransitionPage ] para realizar
/// una transición de página.
///
/// La misma utiliza un [ Transform.translate ]
/// como animación de transición.
///
Page<dynamic> _translateAnimationPageBuilder(BuildContext context,
    {required GoRouterState state,
    required TransitionDirection from,
    required Widget child}) {
  // final width = MediaQuery.sizeOf(context).width;

  return CustomTransitionPage(
      // transitionDuration: const Duration( milliseconds: 1000),
      // reverseTransitionDuration: const Duration( milliseconds: 1000),
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return Transform.translate(
          offset: _getOffset(context, from, animation.value),
          child: child,
        );
      });
}

// -----------------------------------------------------
enum TransitionDirection { left, top, right, bottom }

// -----------------------------------------------------
Offset _getOffset(
    BuildContext context, TransitionDirection from, double value) {
  final size = MediaQuery.sizeOf(context);
  final width = size.width;
  final height = size.height;

  switch (from) {
    case TransitionDirection.top:
      return Offset(0, (value * height));
    case TransitionDirection.bottom:
      return Offset(0, height - (value * height));
    case TransitionDirection.left:
      return Offset(width - (value * width), 0);
    case TransitionDirection.right:
      return Offset((value * width), 0);
  }
}
// -----------------------------------------------------
