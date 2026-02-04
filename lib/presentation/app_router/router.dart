part of 'app_router.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _authShellKey = GlobalKey<NavigatorState>(debugLabel: 'auth');
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

    bool isNativeSplashRemoved = false;
// -----------------------------------------------------
GoRouter createRouter( List<Stream> refreshListenables ) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRouter.auth.fullPath,
    refreshListenable: StreamToListenable(refreshListenables),

    errorBuilder: (context, state) {
      log(state.uri.toString());
      log(state.error.toString());
      return const PageNotFound();
    },
    redirect: (context, state) {
      final authState = context.read<AuthBloc>().state;
      if ( authState.isAuthUnauthenticated ) {
        if ( !(state.fullPath?.contains( AppRouter.auth.fullPath) ?? false)) {
          return AppRouter.auth.fullPath;
        }
      }
      return null;
    },
    routes: <RouteBase>[
      // ****************************************************
      // *** Auth Routes ***
      // ****************************************************
      ShellRoute(
        navigatorKey: _authShellKey,
        builder: (context, state, child) => AuthLayout(child: child),

        routes: [
          GoRoute(
            path: AppRouter.auth.definitionPath,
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
                path: AppRouter.loginWithEmail.definitionPath,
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
                path: AppRouter.onboarding.definitionPath,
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
                path: AppRouter.loginWithPhone.definitionPath,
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
                path: AppRouter.otp.definitionPath,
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
                path: AppRouter.registerWithEmail.definitionPath,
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
                path: AppRouter.registerWithPhone.definitionPath,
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
                path: AppRouter.forgotPassword.definitionPath,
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
        ]
      ),

      // ****************************************************
      // *** Landing routes ***
      // ****************************************************
      ShellRoute(
          navigatorKey: _shellNavigatorKey,
          builder: (context, state, child) => HomeLayout(child: child),

          routes: [
            // home route
            GoRoute(
              path: AppRouter.home.definitionPath,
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
                  path: AppRouter.notFound.definitionPath,
                  builder: (context, state) => const PageNotFound(),
                ),
              ],
            ),

            // Account
            GoRoute(
              path: AppRouter.account.definitionPath,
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
              path: AppRouter.messages.definitionPath,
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
              path: AppRouter.search.definitionPath,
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
