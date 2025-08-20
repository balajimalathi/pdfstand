import 'package:flutter/material.dart';
import 'package:pdfstand/core/extensions/context_extension.dart';
import 'package:toastification/toastification.dart';

/// Created by Balaji Malathi on 8/20/2025 at 17:10.
extension ToastContext on BuildContext {
  _ToastHelper get toast => _ToastHelper(this);
}

class _ToastHelper {
  final BuildContext context;

  _ToastHelper(this.context);

  void _show({
    required ToastificationType type,
    required String title,
    String? description,
    IconData? icon,
  }) {
    toastification.show(
      context: context,
      type: type,
      style: ToastificationStyle.simple,
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        color: Colors.black
      )),
      description: description != null ? Text(description) : null,
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 4),
      // icon: icon != null ? Icon(icon) : null,
      borderRadius: BorderRadius.circular(12.0),
      boxShadow: lowModeShadow,
      closeButton: const ToastCloseButton(showType: CloseButtonShowType.none),
      pauseOnHover: false,
    );
  }

  void success({required String title, String? description, IconData? icon}) =>
      _show(
        type: ToastificationType.success,
        title: "✅ $title",
        description: description,
        icon: icon,
      );

  void error({required String title, String? description, IconData? icon}) =>
      _show(
        type: ToastificationType.error,
        title: "❌ $title",
        description: description,
        icon: icon,
      );

  void warning({required String title, String? description, IconData? icon}) =>
      _show(
        type: ToastificationType.warning,
        title: "⚠️ $title",
        description: description,
        icon: icon,
      );

  void info({required String title, String? description, IconData? icon}) =>
      _show(
        type: ToastificationType.info,
        title: "ℹ️ $title",
        description: description,
        icon: icon,
      );
}
