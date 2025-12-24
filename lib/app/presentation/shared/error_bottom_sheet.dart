
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ErrorBottomSheetLayout extends StatelessWidget {
  const ErrorBottomSheetLayout({
    super.key,
    required this.title,
    required this.message,
    this.onRetry,
  });

  final String title;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.dialogBackgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: constraints.maxHeight,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Error Lottie animation
                    SizedBox(
                      height: 150,
                      width: 150,
                      child: Lottie.asset('assets/json/error.json', repeat: true),
                    ),
                    const SizedBox(height: dimen_16),
                    // Title
                    Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: dimen_8),
                    // Message
                    Text(
                      message,
                      style: theme.textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: dimen_24),
                    // Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text("Dismiss"),
                            ),
                        ),
                        const SizedBox(width: dimen_24),
                        Expanded(
                            child: FilledButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                                onRetry?.call();
                              },
                              child: const Text("Retry"),
                            ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
