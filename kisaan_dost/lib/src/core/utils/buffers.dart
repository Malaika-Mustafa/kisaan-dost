import 'package:flutter/material.dart';
// import 'package:kisaan_dost/src/core/exceptions/exceptions.dart';
// import 'package:kisaan_dost/src/core/handlers/auth_handler.dart';
// import 'package:kisaan_dost/src/core/theme/app_colors.dart';
// import 'package:kisaan_dost/src/core/utils/app_logger.dart';
// import 'package:kisaan_dost/src/core/utils/app_prompts.dart';

mixin Buffers on ChangeNotifier {
  List<String> buffers = [];

  addLoader(String id) {
    buffers.add(id);
    debugPrint('Buffer added: $id');
    notifyListeners();
  }

  removeLoader(String id) {
    buffers.remove(id);
    debugPrint('Buffer remove: $id');
    notifyListeners();
  }

  bool hasLoader(String id) {
    return buffers.contains(id);
  }

  // @protected
  // Future<void> executeAPI({
  //   bool isAuth = false,
  //   bool onUnAuthPrompt = false,
  //   bool showPromt = true,
  //   required String apiEndPoint,
  //   required Future<void> Function() onSuccess,
  //   Future<void> Function(Object)? onError,
  //   Future<void> Function()? onFinally,
  // }) async {
  //   if (hasLoader(apiEndPoint)) return;
  //   try {
  //     addLoader(apiEndPoint);
  //     await onSuccess();
  //   } on UnAuthException catch (e) {
  //     if (!isAuth) {
  //       AuthHandler.ref.logout();
  //     }
  //     if (onUnAuthPrompt) {
  //       Prompts.showSnackBar(e.toString(), color: AppColors.eventRed);
  //     }
  //   } catch (e, stackTrace) {
  //     appPrint('[Error]: ${e.runtimeType}\n');
  //     appPrint('[Error-StackTrace]: $stackTrace');
  //     if (showPromt) {
  //       Prompts.showSnackBar(e.toString(), color: AppColors.eventRed);
  //     }
  //     await onError?.call(e);
  //   } finally {
  //     removeLoader(apiEndPoint);
  //     await onFinally?.call();
  //   }
  // }
}
