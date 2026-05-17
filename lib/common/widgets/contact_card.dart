import 'dart:io';

import 'package:convo_contacts/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

import '../../core/routes/app_routes.dart';

import '../../data/models/contact_model.dart';

import '../../modules/contacts/controllers/contact_controller.dart';

class ContactCard extends GetView<ContactController> {
  final ContactModel contact;

  const ContactCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRoutes.contactDetails, arguments: contact);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Color(0xFFD6DEE8)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Hero(
              tag: contact.id,
              child: CircleAvatar(
                radius: 28,
                backgroundImage: contact.imagePath.isNotEmpty
                    ? FileImage(File(contact.imagePath))
                    : null,
                child: contact.imagePath.isEmpty
                    ? Text(
                        contact.name[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : null,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    contact.phone,
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: GestureDetector(
                onTap: (){
                  controller.toggleFavorite(contact);
                },
                child: Icon(
                  contact.isFavorite ? Icons.favorite : Icons.favorite_border,
                  key: ValueKey(contact.isFavorite),
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
