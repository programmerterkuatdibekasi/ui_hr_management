import 'package:flutter/material.dart';

import 'build_context_ext.dart';

class DialogHelper {
  DialogHelper._();

  static Future<void> showBottomSheet({
    required final BuildContext context,
    required final Widget child,
    final bool isDimissible = true,
    final Color backgroundColor = Colors.white,
  }) {
    return showModalBottomSheet(
      context: context,
      isDismissible: isDimissible,
      isScrollControlled: true,
      enableDrag: isDimissible,
      backgroundColor: backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (context) {
        return PopScope(
          canPop: isDimissible,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: context.hideKeyboard,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: context.deviceHeight * 0.8,
                ),
                child: SafeArea(
                  top: false,
                  child: child,
                ),
              )
            ),
          )
        );
      },
    );
  }
}