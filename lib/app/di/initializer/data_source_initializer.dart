import 'package:music_near_me/app/core/constants/constants.dart';
import 'package:music_near_me/app/core/services/messaging_service.dart';
import 'package:music_near_me/app/data/datasource/local/auth_local_datasource.dart';
import 'package:music_near_me/app/data/datasource/local/driver_location_local_datasource.dart';
import 'package:music_near_me/app/data/datasource/local/profile_local_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/ai_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/auth_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/booking_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/calculate_price_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/client/dio_client.dart';
import 'package:music_near_me/app/data/datasource/remote/fcm_token_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/file_upload_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/help_center_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/listing_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/messaging_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/messaging_remote_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/notifications_remote_data_source.dart';
import 'package:music_near_me/app/data/datasource/remote/payment_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/payments_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/place_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/profile_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/reference_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/reviews_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/vehicle_remote_datasource.dart';

import '../service_locator.dart';
import 'initializer.dart';



class DataSourceInitializer implements Initializer {
  @override
  Future<void> init() async {
    getIt.registerFactory<AuthRemoteDatasource>(() => AuthRemoteDatasourceImpl());

    getIt.registerFactory<AuthLocalDataSource>(() => SharedPrefAuthLocalDataSource());

    getIt.registerFactory<ProfileRemoteDatasource>(() => ProfileRemoteDatasourceImpl());

    getIt.registerFactory<ProfileLocalDataSource>(() => SharedPrefProfileLocalDataSource());

    getIt.registerFactory<PlaceRemoteDataSource>(
      () => PlaceRemoteDataSourceImpl(
        apiKey: 'AIzaSyBqsIPz35q1MKlnlbWw27TG-sOL_SB5IdM',
        client: inject<NetworkClient>(instanceName: unauthorizedClient),
      ),
    );

    getIt.registerFactory<DriverLocationLocalDataSource>(() => DriverLocationLocalDataSourceImpl());

    getIt.registerFactory<ReferenceRemoteDataSource>(() => ReferenceRemoteDataSourceImpl());

    getIt.registerFactory<FileUploadRemoteDatasource>(() => FileUploadRemoteDatasourceImpl());

    getIt.registerFactory<ListingRemoteDatasource>(() => ListingRemoteDatasourceImpl());
    getIt.registerFactory<ReviewsRemoteDatasource>(() => ReviewsRemoteDatasourceImpl());
    getIt.registerFactory<VehicleRemoteDatasource>(() => VehicleRemoteDatasourceImpl());
    getIt.registerFactory<CalculatePriceRemoteDatasource>(() => CalculatePriceRemoteDatasourceImpl());
    getIt.registerFactory<BookingRemoteDatasource>(() => BookingRemoteDatasourceImpl());
    getIt.registerFactory<PaymentRemoteDatasource>(() => PaymentRemoteDatasourceImpl());
    getIt.registerFactory<PaymentsRemoteDatasource>(() => PaymentsRemoteDatasourceImpl());
    getIt.registerFactory<AiRemoteDatasource>(() => AiRemoteDatasourceImpl());
    getIt.registerFactory<MessagingRemoteDataSource>(() => MessagingRemoteDataSourceImpl(messagingService: MessagingService()),);
    getIt.registerFactory<FcmTokenRemoteDatasource>(() => FcmTokenRemoteDatasourceImpl());
    getIt.registerFactory<NotificationsRemoteDataSource>(() => NotificationsRemoteDataSourceImpl());
    getIt.registerFactory<HelpCenterRemoteDataSource>(() => HelpCenterRemoteDataSourceImpl());
  }
}
