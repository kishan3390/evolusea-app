import 'package:flutter/widgets.dart';

typedef NavigationCallback = void Function(BuildContext context);
typedef NavigationCallbackWithParams<T> = void Function(BuildContext context, T params);