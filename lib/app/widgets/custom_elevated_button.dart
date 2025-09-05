import 'package:demo/core/utils/size_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../core/app_export.dart';
import '../theme/theme_helper.dart';
import 'base_button.dart';

class CustomElevatedButton extends BaseButton {
  const CustomElevatedButton({
    super.key,
    this.decoration,
    this.leftIcon,
    this.rightIcon,
    super.margin,
    super.onPressed,
    super.buttonStyle,
    super.alignment,
    super.buttonTextStyle,
    super.isDisabled,
    super.height,
    super.width,
    super.isLoading,
    required super.text,
    this.backgroundColor,
  });

  final BoxDecoration? decoration;

  final Widget? leftIcon;

  final Widget? rightIcon;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(
            alignment: alignment ?? Alignment.center,
            child: buildElevatedButtonWidget,
          )
        : buildElevatedButtonWidget;
  }

  Widget get buildElevatedButtonWidget => Container(
    height: height ?? 52.v,
    width: width ?? double.maxFinite,
    margin: margin,
    decoration:
        decoration ??
        BoxDecoration(
          borderRadius: BorderRadius.circular(12.h),
          gradient: const LinearGradient(
            begin: Alignment(-0.12, -1.0),
            end: Alignment(1.0, 1.0),
            colors: [Color(0xFF2037FB), Color.fromRGBO(32, 55, 251, 0.6)],
            stops: [0.0559, 1.0],
          ),
        ),
    child: ElevatedButton(
      style:
          buttonStyle ??
          ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.h),
            ),
            backgroundColor: backgroundColor ?? appTheme.primaryBlue,
          ),
      onPressed: (isLoading ?? false) ? null : onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leftIcon ?? const SizedBox.shrink(),
          (isLoading ?? false)
              ? Center(
                  child: LoadingAnimationWidget.staggeredDotsWave(
                    color: Colors.white,
                    size: 30,
                  ),
                )
              : Padding(
                  padding: EdgeInsets.only(left: leftIcon == null ? 0 : 10.h),
                  child: Text(
                    text,
                    style:
                        buttonTextStyle ??
                        GoogleFonts.roboto(
                          fontSize: 16.0.fSize,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
          rightIcon ?? const SizedBox.shrink(),
        ],
      ),
    ),
  );
}

class CustomOutlineButton extends BaseButton {
  const CustomOutlineButton({
    super.key,
    this.decoration,
    this.leftIcon,
    this.rightIcon,
    super.margin,
    super.onPressed,
    super.buttonStyle,
    super.alignment,
    super.buttonTextStyle,
    super.isDisabled,
    super.height,
    super.width,
    super.isLoading,
    required super.text,
  });

  final BoxDecoration? decoration;

  final Widget? leftIcon;

  final Widget? rightIcon;

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(
            alignment: alignment ?? Alignment.center,
            child: buildElevatedButtonWidget,
          )
        : buildElevatedButtonWidget;
  }

  Widget get buildElevatedButtonWidget => Container(
    height: height ?? 50.v,
    width: width ?? double.maxFinite,
    margin: margin,
    decoration: decoration,
    child: ElevatedButton(
      style:
          buttonStyle ??
          ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: appTheme.primaryBlue),
              borderRadius: BorderRadius.circular(8.h),
            ),
          ),
      onPressed: isLoading ?? false ? null : onPressed ?? () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leftIcon ?? const SizedBox.shrink(),
          (isLoading ?? false)
              ? Center(
                  child: LoadingAnimationWidget.staggeredDotsWave(
                    color: Colors.white,
                    size: 30,
                  ),
                )
              : Text(
                  text,
                  style:
                      buttonTextStyle ??
                      TextStyle(
                        fontSize: 18.0.fSize,
                        color: appTheme.primaryBlue,
                        fontWeight: FontWeight.w600,
                      ),
                ),
          rightIcon ?? const SizedBox.shrink(),
        ],
      ),
    ),
  );
}
