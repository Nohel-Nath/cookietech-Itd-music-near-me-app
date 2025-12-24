  
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/presentation/modules/splash/view_model/splash_view_model.dart';
import 'package:music_near_me/app/utlis/auth_state_route_extension.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ScreenState<SplashScreen>
    with TickerProviderStateMixin {
  late final SplashViewModel _viewModel;
  late AnimationController _animationController;

  @override
  void initState() {
    _viewModel = factoryViewModel(() => SplashViewModel());
    _animationController = AnimationController(vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _routingWithAuthState(AuthState state) async {
    final routeName = state.routeName;

    if (routeName != null) {
      context.goNamed(routeName,extra: state.extra);
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Lottie.asset(
            'assets/json/splash.json',
            height: 200,
            width: 200,
            controller: _animationController,
            onLoaded: (composition) {
              _animationController
                ..duration = composition.duration
                ..repeat(); // Loop the animation continuously
              
              // Start auth check after a delay (independent of animation)
              Future.delayed(const Duration(seconds: 3), () async {
                final response = await _viewModel.authState.execute();
                response?.when(
                  onSuccess: (value) {
                    Log.debug(value);
                    _routingWithAuthState(value);
                  },
                );
              });
            },
          ),
        ),
      ),
    );
  }
}
