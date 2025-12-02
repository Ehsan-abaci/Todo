
import 'package:flutter/material.dart' show Color, FontWeight, TextStyle;
import 'package:todo/src/core/managers/managers.dart';

TextStyle _getTextStyle(
  double fontSize,
  FontWeight fontWeight, [
  Color? color,
  String? fontFamily,
]) {

  return TextStyle(
    height: 1.6,
    fontSize:fontSize,
    fontWeight: fontWeight,
    color: color,
    fontFamily: fontFamily,
  );
}

TextStyle getRegularStyle({double fontSize = FontSize.s12, Color? color, String? fontFamily}) {
  return _getTextStyle(fontSize, FontWeightManager.regular, color, fontFamily);
}

TextStyle getMediumStyle({double fontSize = FontSize.s12, Color? color, String? fontFamily}) {
  return _getTextStyle(fontSize, FontWeightManager.medium, color, fontFamily);
}

TextStyle getSemiBoldStyle({double fontSize = FontSize.s12, Color? color, String? fontFamily}) {
  return _getTextStyle(fontSize, FontWeightManager.semiBold, color, fontFamily);
}

TextStyle getBoldStyle({double fontSize = FontSize.s12, Color? color, String? fontFamily}) {
  return _getTextStyle(fontSize, FontWeightManager.bold, color, fontFamily);
}
