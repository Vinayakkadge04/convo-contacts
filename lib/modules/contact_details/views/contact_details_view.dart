import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../contacts/controllers/contact_controller.dart';
import '../controllers/contact_details_controller.dart';

class ContactDetailsView extends GetView<ContactDetailsController> {
  const ContactDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final contactController = Get.find<ContactController>();
    const primaryColor = Color(0xFF6C3BFF);
    const secondaryColor = Color(0xFF8E6CFF);
    const backgroundColor = Color(0xFFF5F6FA);
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Obx(() {
        final contact = controller.contact;
        return Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.62,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primaryColor,
                    secondaryColor,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),

              child: Stack(
                children: [

                  Positioned(
                    top: -40,
                    right: -20,
                    child: Container(
                      height: 150,
                      width: 150,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        border: Border.all(
                          color: Colors.white24,
                          width: 2,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 80,
                    left: -40,
                    child: Container(
                      height: 120,
                      width: 120,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        border: Border.all(
                          color: Colors.white12,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),


            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Row(
                        children: [
                          buildTopIcon(
                            icon: Icons.arrow_back_ios_new_rounded,
                            onTap: () => Get.back(),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            "Contact Details",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          buildTopIcon(
                            icon: contact.isFavorite ? Icons.favorite : Icons.favorite_border_rounded,
                            onTap: () {
                              contactController.toggleFavorite(contact);
                            },
                          ),
                          // const SizedBox(width: 10),
                          // buildTopIcon(
                          //   icon: Icons.edit_rounded,
                          //   onTap: () {
                          //     Get.toNamed(
                          //       AppRoutes.addEditContact,
                          //       arguments: contact,
                          //     );
                          //   },
                          // ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),


                    Hero(
                      tag: contact.id,

                      child: Container(
                        padding: const EdgeInsets.all(5),

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,

                          border: Border.all(
                            color: Colors.white,
                            width: 4,
                          ),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.18),
                              blurRadius: 25,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),

                        child: CircleAvatar(
                          radius: 58,
                          backgroundColor: Colors.white,

                          backgroundImage: contact.imagePath.isNotEmpty
                              ? FileImage(File(contact.imagePath))
                              : null,

                          child: contact.imagePath.isEmpty
                              ? Text(
                            contact.name[0].toUpperCase(),

                            style: const TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          )
                              : null,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),


                    Text(
                      contact.name,

                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),


                    Text(
                      contact.phone,

                      style: TextStyle(
                        color: Colors.white.withOpacity(0.92),
                        fontSize: 16,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 24),


                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        buildHeaderActionButton(
                          icon: Icons.call_rounded,
                          title: "Call",

                          onTap: () {
                            controller.callContact();
                          },
                        ),

                        const SizedBox(width: 14),

                        buildHeaderActionButton(
                          icon: Icons.edit_rounded,
                          title: "Edit",

                          onTap: () {
                            Get.toNamed(
                              AppRoutes.addEditContact,
                              arguments: contact,
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 35),
                    Transform.translate(
                      offset: const Offset(0, -10),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(32),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 25,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            buildInfoTile(
                              icon: Icons.email_outlined,
                              title: "Email",
                              value:
                              contact.email.isEmpty
                                  ? "-"
                                  : contact.email,
                            ),

                            const SizedBox(height: 18),

                            buildInfoTile(
                              icon: Icons.business_outlined,
                              title: "Company",
                              value:
                              contact.company.isEmpty
                                  ? "-"
                                  : contact.company,
                            ),

                            const SizedBox(height: 18),

                            buildInfoTile(
                              icon: Icons.notes_rounded,
                              title: "Notes",
                              value:
                              contact.notes.isEmpty
                                  ? "-"
                                  : contact.notes,
                            ),

                            const SizedBox(height: 35),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.red,

                                  side: const BorderSide(
                                    color: Colors.red,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),

                                onPressed: () {
                                  Get.defaultDialog(
                                    title: 'Delete Contact',

                                    middleText:
                                    'Are you sure you want to delete this contact?',

                                    textCancel: 'Cancel',
                                    textConfirm: 'Delete',

                                    confirmTextColor: Colors.white,

                                    buttonColor: Colors.red,

                                    radius: 18,

                                    onConfirm: () async {
                                      await contactController.deleteContact(
                                        contact.id,
                                      );

                                      Get.back();
                                      Get.back();

                                      Get.snackbar(
                                        'Deleted',
                                        'Contact deleted successfully',

                                        backgroundColor: Colors.black87,
                                        colorText: Colors.white,

                                        snackPosition:
                                        SnackPosition.BOTTOM,

                                        margin: const EdgeInsets.all(14),
                                      );
                                    },
                                  );
                                },

                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                ),

                                label: const Text(
                                  'Delete Contact',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }


  Widget buildInfoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FC),

        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: const Color(0xFF6C3BFF).withOpacity(0.1),

              borderRadius: BorderRadius.circular(16),
            ),

            child: Icon(
              icon,
              color: const Color(0xFF6C3BFF),
              size: 24,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget buildHeaderActionButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 13,
        ),

        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),

          borderRadius: BorderRadius.circular(22),

          border: Border.all(
            color: Colors.white.withOpacity(0.25),
          ),
        ),

        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 18,
            ),

            const SizedBox(width: 8),

            Text(
              title,

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTopIcon({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }
}