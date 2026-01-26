import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ui_hr_management/gen/assets.gen.dart';

import '../utils/app_style.dart';
import 'widgets.dart';

class AppForm extends StatefulWidget {
  final String title;
  final TextEditingController? controller;
  final Widget? prefixIcon, suffixIcon;
  final bool isError, isPassword;
  final String? hintText;
  final FocusNode? focusNode;

  const AppForm({
    super.key,
    required this.title,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.isError = false,
    this.isPassword = false,
    this.hintText,
    this.focusNode,
  });

  @override
  State<AppForm> createState() => _AppFormState();
}

class _AppFormState extends State<AppForm> {
  late FocusNode _focusNode;
  late ValueNotifier<bool> _isHide;

  @override
  void initState() {
    super.initState();
    _isHide = ValueNotifier(true);
    _focusNode = widget.focusNode ?? FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _isHide.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: 6.0,
      children: [
        AppText(text: widget.title, textStyle: AppTextStyle.regular12),
        AnimatedBuilder(
          animation: _focusNode,
          builder: (_, _) {
            final eligibleError = !_focusNode.hasFocus && widget.isError;
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                boxShadow: _focusNode.hasFocus
                    ? [
                        BoxShadow(
                          color: eligibleError ? AppColorStyle.red400 : AppColorStyle.purple400,
                          blurRadius: 0,
                          spreadRadius: 3,
                        ),
                      ]
                    : [],
              ),
              child: ValueListenableBuilder(
                valueListenable: _isHide,
                builder: (_, isHide, _) {
                  return TextFormField(
                    focusNode: _focusNode,
                    style: AppTextStyle.regular14,
                    controller: widget.controller,
                    obscureText: widget.isPassword ? isHide : false,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: widget.hintText,
                      prefixIcon: widget.prefixIcon,
                      suffixIcon: () {
                        if (widget.isPassword) {
                          return GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () => _isHide.value = !_isHide.value,
                            child: SvgPicture.asset(isHide ? Assets.icons.icVisibilityOff.path : Assets.icons.icVisibility.path, fit: BoxFit.scaleDown),
                          );
                        }
                        return widget.suffixIcon;
                      } (),
                      hintStyle: AppTextStyle.regular14.copyWith(color: AppColorStyle.gray400),
                      enabledBorder: _border(borderColor: AppColorStyle.gray400),
                      focusedBorder: _border(borderColor: AppColorStyle.purple),
                      errorBorder: _border(borderColor: AppColorStyle.red500),
                      focusedErrorBorder: _border(borderColor: AppColorStyle.purple)
                    ),
                  );
                }
              ),
            );
          }
        )
      ],
    );
  }

  InputBorder _border({required final Color borderColor}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: BorderSide(
        color: borderColor,
      )
    );
  }
}