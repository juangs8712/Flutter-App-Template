import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utilities/app_const.dart';
import '../../../../../di.dart';
import '../../../../../domain/repositories/settings_repository.dart';
import '../../../../app_router/app_router.dart';
import '../../../../i18n/generated/l10n.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Numero de vistas que va a tener el onboarding
const _pageLength = 5;
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// [_PageInfo] contiene la informacion de una tarjeta o pagina del onboarding
class _PageInfo{
  final String title;
  final String description;
  final String imagePath;

  const _PageInfo({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Vista principal del onboarding.
/// 
/// Aqui es donde se muestra la barra de progreso y el boton de continuar.
class OnboardingView extends StatefulWidget {
  /// Vista principal del onboarding.
  /// 
  /// Aqui es donde se muestra la barra de progreso y el boton de continuar.
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  double _progressValue = 0.0;
  bool onboardingCompleted = false;

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _progressValue = 1.0 / _pageLength.toDouble();

    _pageController.addListener(() {
      setState(() {
        _progressValue = ((_pageController.page ?? 0) + 1) / _pageLength.toDouble();
      });
    });
  }
  // -----------------------------------------------------
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  // -----------------------------------------------------
  void _nextPage() {
    if (_currentPage < _pageLength - 1) {
      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }else{
      setState(() {
        onboardingCompleted = true;
      });
    }
  }
  // -----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final theme = Theme.of(context);
    // final textTheme = theme.textTheme;

    final List<_PageInfo> pages = [
      _PageInfo( title: l10n.onboarding1_title, description: l10n.onboarding1_description, imagePath: 'assets/images/onboarding1.png'),
      _PageInfo( title: l10n.onboarding2_title, description: l10n.onboarding2_description, imagePath: 'assets/images/onboarding2.png'),
      _PageInfo( title: l10n.onboarding3_title, description: l10n.onboarding3_description, imagePath: 'assets/images/onboarding3.png'),
      _PageInfo( title: l10n.onboarding4_title, description: l10n.onboarding4_description, imagePath: 'assets/images/onboarding4.png'),
      _PageInfo( title: l10n.onboarding5_title, description: l10n.onboarding5_description, imagePath: 'assets/images/onboarding5.png'),
    ];

    if (onboardingCompleted) {
      return const _OnboardingCompletedWidget();
    }

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              physics: const BouncingScrollPhysics(),
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: pages.map((page) => _PageContentWidget(pageInfo: page)).toList(),
            )
          ),
          const SizedBox( height: 80),

          // Barra de progreso y el boton
          SafeArea(
            child: Container(
              margin: const EdgeInsets.symmetric( horizontal: 30),
              width: 450,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      color: theme.primaryColor,
                      value: _progressValue,
                    ),
                  ),
                  const SizedBox( width: 100 ),

                  IconButton(
                    onPressed: _nextPage,
                    style: IconButton.styleFrom(
                      foregroundColor: Colors.black,
                      backgroundColor: theme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                      )
                    ),
                    icon: const Icon(Icons.arrow_forward)
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Widget que representa el contenido de cada página del onboarding.
/// 
/// Aqui es donde se muestra la imagen junto a los textos de la vista
class _PageContentWidget extends StatelessWidget {
  final _PageInfo pageInfo;
  const _PageContentWidget({required this.pageInfo});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: SizedBox(
          width: 350,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(50),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      width: 200,
                      height: 250,
                      fit: BoxFit.cover,
                      pageInfo.imagePath
                    ),
                  ),
                ),
                const SizedBox( height: 80),

                Text(
                  pageInfo.title,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 8),

                Text(
                  pageInfo.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Vista de finalización de onboarding.
/// 
/// Aqui es donde estan los botones que redirigen al login o al registro
class _OnboardingCompletedWidget extends StatefulWidget {
  const _OnboardingCompletedWidget();

  @override
  State<_OnboardingCompletedWidget> createState() => _OnboardingCompletedWidgetState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _OnboardingCompletedWidgetState extends State<_OnboardingCompletedWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final settingsRepository = getIt<SettingsRepository>();

    return Stack(
      children: [
        SizedBox.expand(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Image.asset(
              'assets/images/onboarding_completed.png',
              fit: BoxFit.cover,
            ),
          ),
        ),

        FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Column(
              spacing: 16,
              children: [
                const Expanded(child: SizedBox(width: double.infinity,)),
                // boton de inicio de sesion
                Container(
                  width: 400,
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: ElevatedButton(
                    onPressed: () async{
                      final go = context.go;
                      await settingsRepository.save(AppConst.firstRun, false);
                      go(AppRouter.loginWithPhone.fullPath );
                    },
                    child: Text(l10n.login_sign_in),
                  ),
                ),

                // boton de registro
                Container(
                  width: 400,
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: ElevatedButton(
                    onPressed: () async{
                      final go = context.go;
                      await settingsRepository.save(AppConst.firstRun, false);
                      go(AppRouter.registerWithPhone.fullPath );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primaryColorDark
                    ),
                    child: Text(
                      l10n.login_register_here,
                      style: textTheme.titleSmall?.copyWith( color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~