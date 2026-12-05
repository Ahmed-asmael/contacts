import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/contact_model.dart';
import 'safe_asset.dart';

class ContactCard extends StatelessWidget {
  final ContactModel contact;
  final VoidCallback onDelete;

  const ContactCard({
    super.key,
    required this.contact,
    required this.onDelete,
  });

  Widget _placeholder() {
    return Container(
      color: AppColors.navyDark,
      padding: const EdgeInsets.all(30),
      child: const SafeAsset(
        path: 'assets/images/image_placeholder.png',
        fallback: Icon(Icons.image, size: 50, color: AppColors.cream),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        color: AppColors.cream,
        child: Column(
          children: [
            // الصورة + الاسم
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  contact.image != null
                      ? Image(
                    image: contact.image!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        _placeholder(),
                  )
                      : _placeholder(),
                  Positioned(
                    left: 8,
                    bottom: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        contact.name,
                        style: const TextStyle(
                          color: AppColors.navy,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // الإيميل والرقم وزرار الحذف
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  _InfoRow(icon: Icons.mail, text: contact.email),
                  const SizedBox(height: 6),
                  _InfoRow(icon: Icons.phone_in_talk, text: contact.phone),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 30,
                    child: ElevatedButton.icon(
                      onPressed: onDelete,
                      icon: const Icon(Icons.delete, size: 14),
                      label: const Text(
                        'Delete',
                        style: TextStyle(fontSize: 11),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.red,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.navy),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10, color: AppColors.navy),
          ),
        ),
      ],
    );
  }
}