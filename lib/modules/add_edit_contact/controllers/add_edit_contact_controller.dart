import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/contact_model.dart';
import 'package:image_picker/image_picker.dart';
import '../../contacts/controllers/contact_controller.dart';

class AddEditContactController extends GetxController {

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final phoneController = TextEditingController();

  final emailController = TextEditingController();

  final companyController = TextEditingController();

  final notesController = TextEditingController();
  final isFavorite = false.obs;
  final isEdit = false.obs;

  final selectedImage = Rx<File?>(null);

  final ImagePicker picker = ImagePicker();
  ContactModel? existingContact;
  final ContactController contactController =
  Get.find<ContactController>();

  @override
  void onInit() {
    if (Get.arguments != null) {
      isEdit.value = true;
      existingContact = Get.arguments;
      populateData();
    }
    super.onInit();
  }

  void populateData() {
    nameController.text = existingContact!.name;
    phoneController.text = existingContact!.phone;
    emailController.text = existingContact!.email;
    companyController.text = existingContact!.company;
    notesController.text = existingContact!.notes;
    isFavorite.value = existingContact!.isFavorite;
    if (existingContact!.imagePath.isNotEmpty) {
      selectedImage.value =
          File(existingContact!.imagePath);
    }
  }


  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }
  Future<void> saveContact() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    if (isEdit.value) {
      final updatedContact = ContactModel(
        id: existingContact!.id,
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
        company: companyController.text.trim(),
        notes: notesController.text.trim(),
        imagePath: existingContact!.imagePath,
        isFavorite: isFavorite.value,
        createdAt: existingContact!.createdAt,
      );
      await contactController.updateContact(updatedContact);
      Get.back();
      Get.snackbar(
        'Updated',
        'Contact updated successfully',
      );
    } else {
      final contact = ContactModel(
        id: const Uuid().v4(),
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
        company: companyController.text.trim(),
        notes: notesController.text.trim(),
        imagePath:
        selectedImage.value?.path ?? '',
        isFavorite: isFavorite.value,
        createdAt: DateTime.now().toIso8601String(),
      );
      await contactController.addContact(contact);
      Get.back();
      Get.snackbar(
        'Success',
        'Contact added successfully',
      );
    }
  }


  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;
  }
  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    companyController.dispose();
    notesController.dispose();
    super.onClose();
  }
}