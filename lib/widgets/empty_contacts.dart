import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'safe_asset.dart';

class EmptyContacts extends StatelessWidget {
  const EmptyContacts({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          SafeAsset(
            path: 'assets/images/empty_contacts.png',
            width: 130,
            fallback: Icon(Icons.contacts, size: 100, color: AppColors.cream),
          ),
          SizedBox(height: 40),
          Text(
            'There is No Contacts Added Here',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}