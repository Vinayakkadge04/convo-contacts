import 'package:get/get.dart';

import '../../modules/add_edit_contact/bindings/add_edit_contact_binding.dart';
import '../../modules/add_edit_contact/views/add_edit_contact_view.dart';
import '../../modules/contact_details/binding/contact_details_binding.dart';
import '../../modules/contact_details/views/contact_details_view.dart';
import '../../modules/contacts/bindings/contact_binding.dart';
import '../../modules/home/bindings/home_binding.dart';
import '../../modules/home/views/home_view.dart';
import '../../modules/splash/views/splash_view.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashView()),

    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      bindings: [HomeBinding(), ContactBinding()],
    ),
    GetPage(
      name: AppRoutes.addEditContact,
      page: () => const AddEditContactView(),
      binding: AddEditContactBinding(),
    ),
    GetPage(
      name: AppRoutes.contactDetails,
      page: () => const ContactDetailsView(),
      binding: ContactDetailsBinding(),
    ),
  ];
}
