// ignore_for_file: deprecated_member_use

import 'package:demo/core/utils/size_utils.dart';

import '../../core/app_export.dart';
import '../../data/models/selectionPopupModel/selection_popup_model.dart';
import '../theme/theme_helper.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    this.alignment,
    this.width,
    this.focusNode,
    this.icon,
    this.autofocus = true,
    this.textStyle,
    this.items,
    this.hintText,
    this.hintStyle,
    this.prefix,
    this.prefixConstraints,
    this.suffix,
    this.suffixConstraints,
    this.contentPadding,
    this.borderDecoration,
    this.fillColor,
    this.filled = false,
    this.validator,
    this.onChanged,
    this.value,
    this.isSearchable,
    this.borderColor,
  });

  final Alignment? alignment;

  final double? width;

  final FocusNode? focusNode;

  final Widget? icon;

  final bool? autofocus;

  final TextStyle? textStyle;

  final List<SelectionPopupModel>? items;

  final String? hintText;

  final TextStyle? hintStyle;

  final Widget? prefix;

  final BoxConstraints? prefixConstraints;

  final Widget? suffix;

  final BoxConstraints? suffixConstraints;

  final EdgeInsets? contentPadding;

  final InputBorder? borderDecoration;

  final Color? fillColor;

  final Color? borderColor;

  final bool? filled;

  final FormFieldValidator<SelectionPopupModel>? validator;

  final Function(SelectionPopupModel)? onChanged;

  final SelectionPopupModel? value;

  final bool? isSearchable;

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(alignment: alignment ?? Alignment.center, child: dropDownWidget)
        : dropDownWidget;
  }

  Widget get dropDownWidget => SizedBox(
    width: width ?? double.maxFinite,
    child: DropdownButtonFormField<SelectionPopupModel>(
      isDense: true,
      iconSize: 0.fSize,
      value: value,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      focusNode: focusNode ?? FocusNode(),
      icon: icon,
      autofocus: autofocus!,
      // style: textStyle ?? CustomTextStyles.titleSmallBold,
      items: items?.map((SelectionPopupModel item) {
        return DropdownMenuItem<SelectionPopupModel>(
          value: item,
          child: Text(
            item.title,
            overflow: TextOverflow.ellipsis,
            // style: hintStyle ?? theme.textTheme.bodySmall,
          ),
        );
      }).toList(),
      decoration: decoration,
      validator: validator,
      onChanged: (value) {
        onChanged!(value!);
      },
    ),
  );

  InputDecoration get decoration => InputDecoration(
    hintText: hintText ?? "Select item",
    hintStyle:
        hintStyle ?? TextStyle(fontSize: 14.0.fSize, color: appTheme.grey),
    prefixIcon: prefix,
    prefixIconConstraints: prefixConstraints,
    suffixIcon: Icon(Icons.arrow_drop_down, color: Colors.grey, size: 20.h),
    suffixIconConstraints: suffixConstraints,
    isDense: true,
    contentPadding: contentPadding ?? EdgeInsets.all(13.v),
    fillColor: fillColor ?? appTheme.backgroundColor,
    filled: true,
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? appTheme.grey, width: 1),
    ),
    border:
        borderDecoration ??
        OutlineInputBorder(
          borderSide: BorderSide(color: borderColor ?? appTheme.grey, width: 1),
        ),
    enabledBorder:
        borderDecoration ??
        OutlineInputBorder(
          borderSide: BorderSide(color: borderColor ?? appTheme.grey, width: 1),
        ),
    focusedBorder:
        borderDecoration ??
        OutlineInputBorder(
          borderSide: BorderSide(color: borderColor ?? appTheme.grey, width: 1),
        ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? appTheme.red, width: 1),
    ),
  );
}
