part of 'usage_dialogs.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mixin FullScreenDialogMixin {
  // -----------------------------------------------------
  Future<T?> showFullScreenDialog<T>({
    required Widget content,
    Widget? title,
    String? titleText,
    List<Widget>? actions,
    EdgeInsetsGeometry? contentPadding,
  }) async {
    final context = AppRouter.context;
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    
    return await showDialog<T>(
      useSafeArea: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog.fullscreen(
          child: Scaffold(
            appBar: (title != null || titleText != null)
              ? AppBar(
                  title: title ?? Text(titleText ?? '', style: titleStyle),
                  actions: actions,
                )
              : null,
            body: content,
          ),
        );
      },
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~