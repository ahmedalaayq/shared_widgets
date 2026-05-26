import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tasky/core/errors/app_error_view.dart';

String mapFlutterErrorToUserMessage(FlutterErrorDetails details) {
  final error = details.exceptionAsString();

  if (error.contains('RenderFlex overflowed')) {
    return 'This screen layout needs adjustment for your device.';
  }

  if (error.contains('Null check operator used on a null value')) {
    return 'Some required data is missing to display this screen.';
  }

  if (error.contains('LateInitializationError')) {
    return 'This screen was opened before it was fully ready.';
  }

  return 'An unexpected UI error occurred.';
}

String? debugOnly(String details) => kDebugMode ? details : null;

void setupGlobalErrorWidget() {
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return AppErrorView(
      icon: Icons.bug_report_outlined,
      title: 'Something went wrong',
      message: mapFlutterErrorToUserMessage(details),
      userDetails: debugOnly(details.exceptionAsString()),
      errorCode: 'FLUTTER-UI',
      primaryActionLabel: 'Restart App',
      onPrimaryAction: () {
        // optional restart logic
      },
    );
  };
}
