import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/payment_method.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/model/setup_intent.dart';
import 'package:music_near_me/app/domain/model/setup_intent_purpose.dart';
import 'package:music_near_me/app/domain/repository/payment_repository.dart';
import 'package:music_near_me/app/domain/use_case/confirm_setup_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_profile_use_case.dart';

class PaymentMethodViewModel extends ViewModel {
  late final PaymentRepository _paymentRepository = inject<PaymentRepository>();
  late final ConfirmSetupUseCase _confirmSetupUseCase =
      inject<ConfirmSetupUseCase>();
  late final GetProfileUseCase _getProfileUseCase = inject<GetProfileUseCase>();

  // Command state for loading payment methods
  late final CommandState<List<PaymentMethod>> loadPaymentMethodsCommand =
      createCommandState<List<PaymentMethod>>(action: _loadPaymentMethods);

  // Command state for creating setup intent
  late final CommandState<SetupIntent> createSetupIntentCommand =
      createCommandState<SetupIntent>(action: _createSetupIntent);

  // Command state for confirming setup intent
  late final CommandState<PaymentMethod> confirmSetupCommand =
      createCommandState<PaymentMethod>(action: _confirmSetup);

  // Command state for getting profile
  late final CommandState<Profile> getProfileCommand =
      createCommandState<Profile>(action: _getProfile);

  // Mutable state for selected payment method
  late final MutableState<PaymentMethod?> _selectedPaymentMethod =
      createMutableState<PaymentMethod?>(initialValue: null);

  DataState<PaymentMethod?> get selectedPaymentMethod => _selectedPaymentMethod;

  PaymentMethodViewModel() {
    // Automatically load payment methods and profile when ViewModel is created
    loadPaymentMethodsCommand.execute();
    getProfileCommand.execute();
  }

  // Getter for easy access to payment methods
  List<PaymentMethod> get paymentMethods =>
      loadPaymentMethodsCommand.value ?? [];

  // Check if payment methods are loading
  bool get isLoading => loadPaymentMethodsCommand.isLoading;

  // Get error if any
  String? get error => loadPaymentMethodsCommand.error?.toString();

  /// Load user's payment methods
  Future<List<PaymentMethod>> _loadPaymentMethods() async {
    final methods = await _paymentRepository.getPaymentMethods();

    // Automatically select the default payment method after loading
    if (methods.isNotEmpty) {
      final defaultMethod = methods.firstWhere(
        (method) => method.isDefault,
        orElse: () => methods.first, // If no default, select the first one
      );
      _selectedPaymentMethod.value = defaultMethod;
    }

    return methods;
  }

  /// Refresh payment methods
  Future<void> refreshPaymentMethods() async {
    await loadPaymentMethodsCommand.execute();
  }

  /// Check if there are any payment methods
  bool get hasPaymentMethods => paymentMethods.isNotEmpty;

  /// Get default payment method
  PaymentMethod? get defaultPaymentMethod {
    try {
      return paymentMethods.firstWhere((method) => method.isDefault);
    } catch (e) {
      return null;
    }
  }

  /// Get non-default payment methods
  List<PaymentMethod> get nonDefaultPaymentMethods {
    return paymentMethods.where((method) => !method.isDefault).toList();
  }

  /// Select a payment method
  void selectPaymentMethod(PaymentMethod paymentMethod) {
    _selectedPaymentMethod.value = paymentMethod;
  }

  /// Get the currently selected payment method object
  PaymentMethod? get selectedPaymentMethodObject {
    final selectedMethod = _selectedPaymentMethod.value;
    if (selectedMethod == null) return null;

    try {
      return paymentMethods.firstWhere(
        (method) => method.id == selectedMethod.id,
      );
    } catch (e) {
      return null;
    }
  }

  /// Check if a payment method is selected
  bool isPaymentMethodSelected(String paymentMethodId) {
    return _selectedPaymentMethod.value?.id == paymentMethodId;
  }

  /// Create setup intent for payment method setup
  Future<SetupIntent> _createSetupIntent() async {
    return await _paymentRepository.createSetupIntent(
      SetupIntentPurpose.payment,
    );
  }

  /// Create setup intent and handle the result
  Future<void> createSetupIntentForAddCard() async {
    await createSetupIntentCommand.execute();
  }

  /// Get setup intent result
  SetupIntent? get setupIntentResult => createSetupIntentCommand.value;

  /// Check if setup intent is loading
  bool get isSetupIntentLoading => createSetupIntentCommand.isLoading;

  /// Get setup intent error
  String? get setupIntentError => createSetupIntentCommand.error?.toString();

  // Private variables to hold confirm setup parameters
  String? _setupIntentId;
  String? _paymentMethodId;
  String? _purpose;

  /// Confirm setup intent with payment method
  Future<PaymentMethod> _confirmSetup() async {
    if (_setupIntentId == null ||
        _paymentMethodId == null ||
        _purpose == null) {
      throw Exception('Setup intent parameters are not set');
    }

    return await _confirmSetupUseCase.execute(
      setupIntentId: _setupIntentId!,
      paymentMethodId: _paymentMethodId!,
      purpose: _purpose!,
    );
  }

  /// Confirm setup intent and handle the result
  Future<void> confirmSetupIntent({
    required String setupIntentId,
    required String paymentMethodId,
    String purpose = 'payment',
  }) async {
    _setupIntentId = setupIntentId;
    _paymentMethodId = paymentMethodId;
    _purpose = purpose;

    await confirmSetupCommand.execute();

    // Refresh payment methods after successful confirmation
    if (confirmSetupCommand.isSuccess) {
      await refreshPaymentMethods();
    }
  }

  /// Get confirm setup result
  PaymentMethod? get confirmSetupResult => confirmSetupCommand.value;

  /// Check if confirm setup is loading
  bool get isConfirmSetupLoading => confirmSetupCommand.isLoading;

  /// Get confirm setup error
  String? get confirmSetupError => confirmSetupCommand.error?.toString();

  /// Check if confirm setup is successful
  bool get isConfirmSetupSuccess => confirmSetupCommand.isSuccess;

  /// Load user profile
  Future<Profile> _getProfile() async {
    return await _getProfileUseCase.execute();
  }

  /// Get profile result
  Profile? get profile => getProfileCommand.value;

  /// Check if profile is loading
  bool get isProfileLoading => getProfileCommand.isLoading;

  /// Get profile error
  String? get profileError => getProfileCommand.error?.toString();

  /// Get user's display name for cards
  String get cardHolderName {
    final userProfile = profile;
    if (userProfile != null && userProfile.name.isNotEmpty) {
      return userProfile.name;
    }
    return 'Card Holder';
  }
}
