import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:music_near_me/app/app.dart';
import 'package:music_near_me/app/core/services/app_service.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.top],
  );

  await AppService().start();
  Stripe.publishableKey =
  'pk_live_51S451LCaxxygia7R5585yECZ3yERojYYIYSspCIhrXv6olbKWqVt4Jwx8nvc0ijW40P8DArhUKQ7or8N5cxPRUkA00REZ6Krk1';

  runApp(const App());
}


