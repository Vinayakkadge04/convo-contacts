import 'package:get/get.dart';

import '../../../data/models/contact_model.dart';
import '../../../data/repositories/contact_repository.dart';

class ContactController extends GetxController {
  final ContactRepository repository = ContactRepository();
  final contacts = <ContactModel>[].obs;
  final isLoading = false.obs;
  final searchQuery = ''.obs;
  @override
  void onInit() {
    loadContacts();
    super.onInit();
  }

  Future<void> loadContacts() async {
    isLoading.value = true;
    contacts.value = await repository.getAllContacts();
    isLoading.value = false;
  }

  Future<void> addContact(ContactModel contact) async {
    await repository.addContact(contact);
    await loadContacts();
  }

  Future<void> updateContact(ContactModel contact) async {
    await repository.updateContact(contact);
    await loadContacts();
  }

  Future<void> deleteContact(String id) async {
    await repository.deleteContact(id);
    await loadContacts();
  }

  Future<void> toggleFavorite(ContactModel contact) async {
    final updatedContact = ContactModel(
      id: contact.id,
      name: contact.name,
      phone: contact.phone,
      email: contact.email,
      company: contact.company,
      notes: contact.notes,
      imagePath: contact.imagePath,
      isFavorite: !contact.isFavorite,
      createdAt: contact.createdAt,
    );
    await repository.updateContact(updatedContact);
    await loadContacts();
  }

  List<ContactModel> get filteredContacts {
    if (searchQuery.value.isEmpty) {
      return contacts;
    }
    return contacts.where((contact) {
      return contact.name.toLowerCase().contains(
        searchQuery.value.toLowerCase(),
      );
    }).toList();
  }

  void updateSearch(String query) {
    searchQuery.value = query;
  }
}
