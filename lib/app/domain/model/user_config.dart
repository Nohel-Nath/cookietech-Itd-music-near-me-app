import 'package:equatable/equatable.dart';

class UserConfig extends Equatable{
  final bool onboardingCompleted;

  const UserConfig({required this.onboardingCompleted});

  @override
  List<Object?> get props => [
    onboardingCompleted,
  ];
}