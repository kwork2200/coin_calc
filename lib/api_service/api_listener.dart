import 'package:flutter/foundation.dart';

import '../utils/constants.dart';

abstract class ApiResponseListener<T> {
  void onSuccess(T data);
  void onError(String message, int? statusCode);
}
class CommonApiResponseListener<T> implements ApiResponseListener<T> {
  final void Function(T) onSuccessCallback;
  final String? successMessage;
  final void Function(String, int?)? onErrorCallback;

  CommonApiResponseListener({required this.onSuccessCallback, this.onErrorCallback, this.successMessage});

  @override
  void onSuccess(T data) {
    debugPrint('data: $data');

    if (successMessage != null && successMessage!.isNotEmpty) {
      Constants.showCommonSnackBar(message: successMessage!, isError: false);
    }
    onSuccessCallback(data);
  }

  @override
  void onError(String message, int? statusCode) {
    debugPrint('Error: $message ($statusCode)');

    if (onErrorCallback!=null) {
      onErrorCallback!(message, statusCode);
    }
    Constants.showCommonSnackBar(message: message, isError: true);
  }
}
