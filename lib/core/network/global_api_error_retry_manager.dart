import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/loaders/loader.dart';
import '../../shared/widgets/common_app_button.dart';
import '../errors/failure.dart';

class GlobalApiErrorRetryManager {
  GlobalApiErrorRetryManager._();

  static final GlobalApiErrorRetryManager instance =
      GlobalApiErrorRetryManager._();

  final Map<String, Future<void> Function()> _retryCallbacks = {};
  bool _isDialogShowing = false;

  void addRetry({required String key, required Future<void> Function() retry}) {
    _retryCallbacks[key] = retry;
    _showDialogIfNeeded();
  }

  void addFailureRetry({
    required Failure failure,
    required String key,
    required Future<void> Function() retry,
  }) {
    if (!failure.isRetryable) return;
    addRetry(key: key, retry: retry);
  }

  void _showDialogIfNeeded() {
    if (_isDialogShowing || _retryCallbacks.isEmpty) return;

    _isDialogShowing = true;

    SchedulerBinding.instance.addPostFrameCallback((_) {
      final context = LoaderManager.navigatorKey.currentContext;
      if (context == null || !context.mounted) {
        _isDialogShowing = false;
        return;
      }

      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          final l10n = AppLocalizations.of(dialogContext);

          return _GlobalRetryDialog(
            title: l10n?.somethingWentWrong ?? 'Something went wrong',
            message: l10n?.globalApiRetryMessage ?? 'Please try again.',
            retryText: l10n?.retry ?? 'Retry',
            onRetry: _retryAll,
          );
        },
      ).whenComplete(() {
        _isDialogShowing = false;
      });
    });
  }

  Future<bool> _retryAll() async {
    final callbacks = Map<String, Future<void> Function()>.from(
      _retryCallbacks,
    );
    _retryCallbacks.clear();

    var isSuccess = true;

    for (final entry in callbacks.entries) {
      try {
        await entry.value();
      } catch (_) {
        isSuccess = false;
        _retryCallbacks[entry.key] = entry.value;
      }
    }

    return isSuccess && _retryCallbacks.isEmpty;
  }
}

class _GlobalRetryDialog extends StatefulWidget {
  final String title;
  final String message;
  final String retryText;
  final Future<bool> Function() onRetry;

  const _GlobalRetryDialog({
    required this.title,
    required this.message,
    required this.retryText,
    required this.onRetry,
  });

  @override
  State<_GlobalRetryDialog> createState() => _GlobalRetryDialogState();
}

class _GlobalRetryDialogState extends State<_GlobalRetryDialog> {
  bool _isRetrying = false;

  Future<void> _onRetry() async {
    if (_isRetrying) return;

    setState(() {
      _isRetrying = true;
    });

    final success = await widget.onRetry();

    if (!mounted) return;

    if (success) {
      Navigator.of(context, rootNavigator: true).pop();
      return;
    }

    setState(() {
      _isRetrying = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 28.w),
      backgroundColor: AppColors.transparent,
      elevation: 0,
      child: Container(
        padding: EdgeInsetsDirectional.fromSTEB(22.w, 24.h, 22.w, 20.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.10),
              blurRadius: 24.r,
              offset: Offset(0, 10.h),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 64.sp,
              width: 64.sp,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.orangePrimary.withValues(alpha: 0.12),
              ),
              child: Icon(
                Icons.wifi_tethering_error_rounded,
                color: AppColors.orangePrimary,
                size: 34.sp,
              ),
            ),
            SizedBox(height: 18.h),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge?.copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              widget.message,
              textAlign: TextAlign.center,
              style: textTheme.displaySmall?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textFieldHintTextColor,
                height: 1.4,
              ),
            ),
            SizedBox(height: 22.h),
            CommonButton(
              text: widget.retryText,
              height: 46.h,
              radius: 12.r,
              isLoading: _isRetrying,
              onTap: _onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
