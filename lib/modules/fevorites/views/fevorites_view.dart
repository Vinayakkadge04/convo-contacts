import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/widgets/contact_card.dart';
import '../../../common/widgets/empty_widget.dart';
import '../../contacts/controllers/contact_controller.dart';
class FavoritesView extends GetView<ContactController> {

  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {

    return Obx(() {

      final favoriteContacts = controller.contacts
          .where((contact) => contact.isFavorite)
          .toList();

      if (favoriteContacts.isEmpty) {

        return const EmptyWidget(

          title: 'No Favorite Contacts',

          subtitle:
          'Your favorite contacts will appear here for quick access.',
        );
      }

      return ListView.builder(

        padding: const EdgeInsets.all(16),

        itemCount: favoriteContacts.length,

        itemBuilder: (context, index) {

          final contact = favoriteContacts[index];

          return ContactCard(
            contact: contact,
          );
        },
      );
    });
  }
}