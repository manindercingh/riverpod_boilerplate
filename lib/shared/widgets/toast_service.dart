import 'package:fluttertoast/fluttertoast.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';

abstract class ToastService {
  static void show({required String? msg, bool isError = false}) {
    if (msg == "null") {
      msg = "";
      logConsole("toast dismissed as msg was null");
    }

    if (msg?.isNotEmpty ?? false) {
      try {
        Fluttertoast.cancel();
        Fluttertoast.showToast(
          msg: msg ?? "",
          backgroundColor: AppColors.black,
          textColor: AppColors.white,
          toastLength: isError ? Toast.LENGTH_LONG : Toast.LENGTH_SHORT,
          fontSize: 16,
          gravity: ToastGravity.BOTTOM,
        );
      } catch (e) {
        logConsole(e);
      }
    }
  }
}
