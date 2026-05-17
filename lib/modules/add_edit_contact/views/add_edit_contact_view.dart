import 'package:convo_contacts/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/widgets/custom_textField.dart';
import '../../../core/utils/validation.dart';
import '../controllers/add_edit_contact_controller.dart';

class AddEditContactView extends GetView<AddEditContactController> {
  const AddEditContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() {
          return Text(controller.isEdit.value ? 'Edit Contact' : 'Add Contact');
        }),
      ),

      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Form(
            key: controller.formKey,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Obx(() {
                    return GestureDetector(
                      onTap: () {
                        controller.pickImage();
                      },
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: controller.selectedImage.value != null
                            ? FileImage(controller.selectedImage.value!)
                            : null,
                        child: controller.selectedImage.value == null
                            ? const Icon(Icons.add_a_photo, size: 35)
                            : null,
                      ),
                    );
                  }),
                  const SizedBox(height: 24),
                  /// ---------------- NAME ----------------
                  CustomTextField(
                    controller: controller.nameController,
                    hint: 'Full Name',
                    textCapitalization: TextCapitalization.words,
                    validator: Validators.validateName,
                  ),
                  const SizedBox(height: 16),
                  /// ---------------- PHONE ----------------
                  CustomTextField(
                    controller: controller.phoneController,
                    hint: 'Phone Number',
                    validator: Validators.validatePhone,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      hintText: 'Email Address',
                    ),
                    validator: Validators.validateEmail,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: controller.companyController,
                    decoration: const InputDecoration(hintText: 'Company'),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: controller.notesController,
                    maxLines: 4,
                    decoration: const InputDecoration(hintText: 'Notes'),
                  ),
                  const SizedBox(height: 20),
                  Obx(() {
                    return SwitchListTile(
                      value: controller.isFavorite.value,
                      onChanged: (value) {
                        controller.toggleFavorite();
                      },
                      activeTrackColor: AppColors.primary,
                      title: const Text('Mark as Favorite'),
                    );
                  }),
                  const SizedBox(height: 30),
                 
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: GestureDetector(
                      onTap: () {
                        controller.saveContact();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(30)
                        ),
                        child: Center(
                          child: Obx(() {
                            return Text(
                              controller.isEdit.value
                                  ? 'Update Contact'
                                  : 'Save Contact',
                              style: TextStyle(color: Colors.white,
                              fontWeight: FontWeight.w600
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
