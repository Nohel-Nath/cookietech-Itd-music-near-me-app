import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/core/services/app_service.dart';

extension RouteExtension on BuildContext {
  Future<T?> pushModalBottomSheet<T extends Object?>({
    required WidgetBuilder builder,
    required String routeName,
    Color? backgroundColor,
    String? barrierLabel,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    Color? barrierColor,
    bool isScrollControlled = false,
    double scrollControlDisabledMaxHeightRatio = 9.0 / 16.0,
    bool useRootNavigator = false,
    bool isDismissible = true,
    bool enableDrag = true,
    bool? showDragHandle,
    bool useSafeArea = false,
    AnimationController? transitionAnimationController,
    Offset? anchorPoint,
    AnimationStyle? sheetAnimationStyle,
  }) {
    assert(
    (this as Element).mounted,
    'BuildContext is not mounted. Cannot push ModalBottomSheet with routeName "$routeName".',
    );

    return showModalBottomSheet<T>(
      context: this,
      routeSettings: RouteSettings(name: routeName),
      builder: builder,
      backgroundColor: backgroundColor,
      barrierLabel: barrierLabel,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      barrierColor: barrierColor,
      isScrollControlled: isScrollControlled,
      scrollControlDisabledMaxHeightRatio: scrollControlDisabledMaxHeightRatio,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
      useSafeArea: useSafeArea,
      transitionAnimationController: transitionAnimationController,
      anchorPoint: anchorPoint,
      sheetAnimationStyle: sheetAnimationStyle,
    );
  }

  // --- Updated pushDialog method ---
  Future<T?> pushDialog<T extends Object?>({
    required WidgetBuilder builder,
    required String routeName,
    bool isFullScreenDialog = false, // New parameter, default to false
    // --- Parameters for standard dialog (isFullScreenDialog = false) ---
    bool barrierDismissible = true,
    Color? barrierColor, // Defaults to Colors.black54
    String? barrierLabel,
    bool useSafeArea = true, // For showDialog's internal safe area usage
    Offset? anchorPoint,    // Specific to showDialog
    // --- Parameters applicable to both modes ---
    bool useRootNavigator = false,
  }) {
    // Basic mounted check (best effort for BuildContext)
    // Note: `mounted` is truly reliable only on State objects.
    // Casting to Element is a common pattern in extensions but might fail
    // if the BuildContext isn't an Element context.
    assert(
    (this as Element).mounted,
    'BuildContext is not mounted. Cannot push Dialog/Route with routeName "$routeName".',
    );

    if (isFullScreenDialog) {
      // --- Use Navigator.push for a full-screen modal page route ---
      // This behaves like a regular page navigation regarding system UI (status bar)
      return Navigator.of(this, rootNavigator: useRootNavigator).push<T>(
        MaterialPageRoute<T>(
          builder: builder, // Your builder provides the content (e.g., a Scaffold)
          settings: RouteSettings(name: routeName),
          fullscreenDialog: true, // Ensures modal presentation (usually slide up/down)
          // and treats it as a full page regarding UI.
        ),
      );
    } else {
      // --- Use showDialog for a standard modal dialog ---
      return showDialog<T>(
        context: this,
        routeSettings: RouteSettings(name: routeName),
        builder: builder,
        barrierDismissible: barrierDismissible,
        barrierColor: barrierColor,
        barrierLabel: barrierLabel,
        useSafeArea: useSafeArea, // How showDialog positions itself relative to safe area
        useRootNavigator: useRootNavigator,
        anchorPoint: anchorPoint,
      );
    }
  }

  /// Pops up to a specific route and then navigates to a new route using GoRouter.
  /// 
  /// For example, if the navigation stack is A -> B -> C, and you call:
  /// `popUpToAndPush('A', '/d')`, it will pop up to A and then push D,
  /// resulting in A -> D.
  /// 
  /// If the target route is not found in the stack, it will pop all routes
  /// and then push the new route.
  void popUpToAndPush({
    required String popUpToRouteName,
    required String pushRouteName,
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParams = const <String, dynamic>{},
    Object? extra,
  }) {
    assert(
      (this as Element).mounted,
      'BuildContext is not mounted. Cannot perform navigation.',
    );

    final currentLocation = AppService.path;
    final pathSegments = currentLocation.split('/').where((s) => s.isNotEmpty).toList();

    // Find the index of the route to pop up to
    int targetIndex = -1;
    for (int i = pathSegments.length - 1; i >= 0; i--) {
      if (pathSegments[i] == popUpToRouteName) {
        targetIndex = i;
        break;
      }
    }

    if (targetIndex >= 0) {
      // Pop up to the target route
      for (int i = pathSegments.length - 1; i > targetIndex; i--) {
        pop();
      }
    } else {
      // If route not found, pop all routes
      while (canPop()) {
        pop();
      }
    }

    // Push the new route
    pushNamed(pushRouteName, 
      extra: extra, 
      queryParameters: queryParams,
      pathParameters: pathParameters
    );
  }

  /// Pops up to a specific route and then replaces the current route with a new one using GoRouter.
  /// 
  /// For example, if the navigation stack is A -> B -> C, and you call:
  /// `popUpToAndReplace('A', '/d')`, it will pop up to A and then replace A with D,
  /// resulting in D.
  void popUpToAndReplace({
    required String popUpToRouteName,
    required String replaceRouteName,
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParams = const <String, dynamic>{},
    Object? extra,
  }) {
    assert(
      (this as Element).mounted,
      'BuildContext is not mounted. Cannot perform navigation.',
    );

    final currentLocation = AppService.path;
    final pathSegments = currentLocation.split('/').where((s) => s.isNotEmpty).toList();

    // Find the index of the route to pop up to
    int targetIndex = -1;
    for (int i = pathSegments.length - 1; i >= 0; i--) {
      if (pathSegments[i] == popUpToRouteName) {
        targetIndex = i;
        break;
      }
    }

    if (targetIndex >= 0) {
      // Pop up to the target route
      for (int i = pathSegments.length - 1; i > targetIndex; i--) {
        pop();
      }
    } else {
      // If route not found, pop all routes
      while (canPop()) {
        pop();
      }
    }

    // Replace the current route with the new one
    replaceNamed(replaceRouteName, 
      extra: extra, 
      queryParameters: queryParams,
      pathParameters: pathParameters
    );
  }

  /// Pops up to a specific route without pushing a new route.
  /// 
  /// For example, if the navigation stack is A -> B -> C -> D, and you call:
  /// `popUpTo('A')`, it will pop back to A, resulting in just A.
  /// 
  /// This is useful for going back to the home page or any other specific route
  /// in the navigation stack.
  /// 
  /// If the target route is not found in the stack, it will pop all routes
  /// and go to the root route.
  void popUpTo(String targetRouteName) {
    assert(
      (this as Element).mounted,
      'BuildContext is not mounted. Cannot perform navigation.',
    );

    final currentLocation = AppService.path;
    final pathSegments = currentLocation.split('/').where((s) => s.isNotEmpty).toList();

    // Find the index of the route to pop up to
    int targetIndex = -1;
    for (int i = pathSegments.length - 1; i >= 0; i--) {
      if (pathSegments[i] == targetRouteName) {
        targetIndex = i;
        break;
      }
    }

    if (targetIndex >= 0) {
      // Pop up to the target route (stop before the target, so target remains)
      for (int i = pathSegments.length - 1; i > targetIndex; i--) {
        if (canPop()) {
          pop();
        }
      }
    } else {
      // If route not found, pop all routes to go to root
      while (canPop()) {
        pop();
      }
    }
  }

  /// Pops up to the home page (root route).
  /// 
  /// This is a convenience method that pops all routes in the stack
  /// to return to the home/root page.
  void popUpToHome() {
    assert(
      (this as Element).mounted,
      'BuildContext is not mounted. Cannot perform navigation.',
    );

    // Pop all routes to go back to root/home
    while (canPop()) {
      pop();
    }
  }
}