import 'package:flutter/material.dart';

void pushNamed(BuildContext context, String routeName, {Object? arguments}) {
  Navigator.of(context).pushNamed(routeName, arguments: arguments);
}

void pushNamedReplace(BuildContext context, String routeName, {Object? arguments}) {
  Navigator.of(context).pushReplacementNamed(routeName, arguments: arguments);
}

void pushNamedUntil(BuildContext context, String routeName, {Object? arguments}) {
  Navigator.of(context).pushNamedAndRemoveUntil(
    routeName,
        (route) => false,
    arguments: arguments,
  );
}

void pop(BuildContext context) {
  if (Navigator.canPop(context)) {
    Navigator.of(context).pop();
  }
}
