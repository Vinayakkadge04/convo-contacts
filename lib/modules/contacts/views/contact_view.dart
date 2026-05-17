import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/widgets/contact_card.dart';
import '../../../common/widgets/empty_widget.dart';

import '../../../common/widgets/search_widget.dart';
import '../controllers/contact_controller.dart';

class ContactsView extends GetView<ContactController> {
  const ContactsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SearchWidget(onChanged: controller.updateSearch),
        Expanded(
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            final contacts = controller.filteredContacts;

            if (contacts.isEmpty) {
              return const EmptyWidget(
                title: 'No Contacts Found',
                subtitle: 'Start building your network by adding contacts.',
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await controller.loadContacts();
              },

              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  return ContactCard(contact: contact);
                },
              ),
            );
          }),
        ),
      ],
    );
  }
}
