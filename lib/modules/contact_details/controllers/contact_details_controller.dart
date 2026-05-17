import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/contact_model.dart';
import '../../contacts/controllers/contact_controller.dart';

class ContactDetailsController extends GetxController {
  final ContactController _contactController = Get.find<ContactController>();
  late String contactId;

  ContactModel get contact {
    return _contactController.contacts.firstWhere(
      (c) => c.id == contactId,
      orElse: () => Get.arguments as ContactModel,
    );
  }

  @override
  void onInit() {
    final ContactModel argContact = Get.arguments;
    contactId = argContact.id;
    super.onInit();
  }

  Future<void> callContact() async {
    final Uri uri = Uri(
      scheme: 'tel',
      path: contact.phone,
    );
    await launchUrl(uri);
  }
}