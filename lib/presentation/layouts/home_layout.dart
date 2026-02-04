import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


import '../app_router/app_router.dart';
import '../features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import '../shared/blocs/localization/navigation_var/navigation_bar_cubit.dart';


// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class HomeLayout extends StatelessWidget {
  final Widget child;
  const HomeLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if ( state.isAuthUnauthenticated ) {
            context.go(AppRouter.loginWithPhone.fullPath);
          }
        },
        child: child,
      ),

      bottomNavigationBar: BlocListener<NavigationBarCubit, NavigationBarState>(
        listener: (context, state) {
          switch (state.selectedIndex) {
            case 0:
              context.go(AppRouter.home.fullPath);
              break;
            case 1:
              context.go(AppRouter.search.fullPath);
              break;
            case 2:
              context.go(AppRouter.messages.fullPath);
              break;
            case 3:
              context.go(AppRouter.account.fullPath);
              break;
          }
        },
        child: BottomNavigationBar(
          currentIndex: context.watch<NavigationBarCubit>().state.selectedIndex,
          showUnselectedLabels: true,
          selectedItemColor: Colors.black,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
              icon: Icon(Icons.message),
              label: 'Messages',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'More'),
          ],
          onTap: (value) {
            context.read<NavigationBarCubit>().selectIndex(value);
          },
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~