import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';

class ConvoContactsApp extends StatelessWidget {
  const ConvoContactsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ConvoContacts',

      theme: AppTheme.lightTheme,

      initialRoute: AppRoutes.splash,

      getPages: AppPages.pages,
    );
  }
}