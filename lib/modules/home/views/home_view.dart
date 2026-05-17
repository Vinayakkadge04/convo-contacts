import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/widgets/app_bottom_navigation.dart';
import '../../../core/routes/app_routes.dart';
import '../../contacts/views/contact_view.dart';
import '../../fevorites/views/fevorites_view.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [const ContactsView(), const FavoritesView()];

    return Obx(() {
      return Scaffold(
        appBar: AppBar(title: const Text('ConvoContacts')),
        body: SafeArea(child: pages[controller.currentIndex.value]),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Get.toNamed(AppRoutes.addEditContact),
          child: const Icon(Icons.add),
          // label: const Text('Add Contact'),
        ),
        bottomNavigationBar: AppBottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
        ),
      );
    });
  }
}
