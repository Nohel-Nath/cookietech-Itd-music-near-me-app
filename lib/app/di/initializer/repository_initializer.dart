  
import 'package:music_near_me/app/data/datasource/local/driver_location_local_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/booking_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/calculate_price_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/file_upload_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/listing_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/payment_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/place_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/reference_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/reviews_remote_datasource.dart';
import 'package:music_near_me/app/data/datasource/remote/vehicle_remote_datasource.dart';
import 'package:music_near_me/app/data/repository_impl/auth_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/booking_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/calculate_price_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/driver_location_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/file_upload_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/listing_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/reviews_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/place_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/profile_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/reference_repository_impl.dart';
import 'package:music_near_me/app/data/repository_impl/vehicle_repository_impl.dart';
import 'package:music_near_me/app/di/initializer/initializer.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/repository/auth_repository.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';
import 'package:music_near_me/app/domain/repository/calculate_price_repository.dart';
import 'package:music_near_me/app/domain/repository/driver_location_repository.dart';
import 'package:music_near_me/app/domain/repository/file_upload_repository.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';
import 'package:music_near_me/app/domain/repository/reviews_repository.dart';
import 'package:music_near_me/app/domain/repository/place_repository.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';
import 'package:music_near_me/app/domain/repository/reference_repository.dart';
import 'package:music_near_me/app/domain/repository/vehicle_repository.dart';
import 'package:music_near_me/app/domain/repository/messaging_repository.dart';
import 'package:music_near_me/app/data/repository/messaging_repository_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/fcm_token_remote_datasource.dart';
import 'package:music_near_me/app/data/repository_impl/fcm_token_repository_impl.dart';
import 'package:music_near_me/app/domain/repository/fcm_token_repository.dart';
import 'package:music_near_me/app/domain/repository/payment_repository.dart';
import 'package:music_near_me/app/data/repository_impl/payment_repository_impl.dart';
import 'package:music_near_me/app/domain/repository/payments_repository.dart';
import 'package:music_near_me/app/data/repository_impl/payments_repository_impl.dart';
import 'package:music_near_me/app/domain/repository/ai_repository.dart';
import 'package:music_near_me/app/data/repository_impl/ai_repository_impl.dart';
import 'package:music_near_me/app/domain/repository/notification_repository.dart';
import 'package:music_near_me/app/data/repository/notification_repository_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/notifications_remote_data_source.dart';
import 'package:music_near_me/app/domain/repository/help_center_repository.dart';
import 'package:music_near_me/app/data/repository_impl/help_center_repository_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/help_center_remote_datasource.dart';

  

class RepositoryInitializer implements Initializer {
  @override
  Future<void> init() async {
    // Register Auth Token Provider

    // Auth Repository
    getIt.registerFactory<AuthRepository>(() => AuthRepositoryImpl());

    getIt.registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl());

    getIt.registerFactory<PlaceRepository>(
      () => PlaceRepositoryImpl(inject<PlaceRemoteDataSource>()),
    );

    getIt.registerLazySingleton<DriverLocationRepository>(
      () => DriverLocationRepositoryImpl(localDataSource: inject<DriverLocationLocalDataSource>()),
    );

    getIt.registerFactory<ReferenceRepository>(
      () => ReferenceRepositoryImpl(remoteDataSource: inject<ReferenceRemoteDataSource>()),
    );

    getIt.registerFactory<FileUploadRepository>(
      () => FileUploadRepositoryImpl(inject<FileUploadRemoteDatasource>()),
    );

    getIt.registerFactory<ListingRepository>(
      () => ListingRepositoryImpl(inject<ListingRemoteDatasource>()),
    );
    getIt.registerFactory<ReviewsRepository>(
      () => ReviewsRepositoryImpl(inject<ReviewsRemoteDatasource>()),
    );
    getIt.registerFactory<VehicleRepository>(
      () => VehicleRepositoryImpl(inject<VehicleRemoteDatasource>()),
    );

    getIt.registerFactory<CalculatePriceRepository>(
          () => CalculatePriceRepositoryImpl(inject<CalculatePriceRemoteDatasource>()),
    );

    getIt.registerFactory<BookingRepository>(
          () => BookingRepositoryImpl(inject<BookingRemoteDatasource>()),
    );
    getIt.registerFactory<PaymentRepository>(
          () => PaymentRepositoryImpl(inject<PaymentRemoteDatasource>()),
    );
    getIt.registerFactory<PaymentsRepository>(
          () => PaymentsRepositoryImpl(),
    );
    getIt.registerFactory<AiRepository>(
          () => AiRepositoryImpl(),
    );
    getIt.registerFactory<MessagingRepository>(
      () => MessagingRepositoryImpl(remoteDataSource: inject()),
    );
    getIt.registerFactory<FcmTokenRepository>(() => FcmTokenRepositoryImpl(inject<FcmTokenRemoteDatasource>()));
    getIt.registerFactory<NotificationRepository>(
      () => NotificationRepositoryImpl(inject<NotificationsRemoteDataSource>()),
    );
    getIt.registerFactory<HelpCenterRepository>(
      () => HelpCenterRepositoryImpl(inject<HelpCenterRemoteDataSource>()),
    );
  }
}
