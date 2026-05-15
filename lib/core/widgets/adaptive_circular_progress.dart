import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/app/platform_type/app_platform.dart';

/// Виджет с адаптивным элементом загрузки с в зависимости от [AppPlatform]
class AdaptiveCircularProgressWidget extends StatelessWidget {
  const AdaptiveCircularProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    switch (AppPlatforms.get()) {
      case AppPlatform.web:
        return const CircularProgressIndicator();
      case AppPlatform.ios:
        return const CupertinoActivityIndicator();
      case AppPlatform.android:
        return const CircularProgressIndicator();
    }
  }
}
