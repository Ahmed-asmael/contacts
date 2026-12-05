import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/contact_model.dart';
import '../models/sample_contacts.dart';
import '../widgets/add_contact_sheet.dart';
import '../widgets/contact_card.dart';
import '../widgets/empty_contacts.dart';
import '../widgets/route_logo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // خليها true لو عايز تشوف الداتا التجريبية اللي في التصميم
  static const bool _useSampleData = false;

  final List<ContactModel> _contacts = [];

  @override
  void initState() {
    super.initState();
    if (_useSampleData) {
      _contacts.addAll(sampleContacts());
    }
  }

  Future<void> _openAddSheet() async {
    final result = await showModalBottomSheet<ContactModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddContactSheet(),
    );
    if (result != null) {
      setState(() => _contacts.add(result));
    }
  }

  void _deleteContact(int index) {
    setState(() => _contacts.removeAt(index));
  }

  void _deleteAll() {
    setState(() => _contacts.clear());
  }

  @override
  Widget build(BuildContext context) {
    final hasContacts = _contacts.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.navy,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              const RouteLogo(height: 40),
              const SizedBox(height: 16),
              Expanded(
                child: hasContacts
                    ? GridView.builder(
                  padding: const EdgeInsets.only(bottom: 150),
                  itemCount: _contacts.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.78,
                  ),
                  itemBuilder: (context, index) => ContactCard(
                    contact: _contacts[index],
                    onDelete: () => _deleteContact(index),
                  ),
                )
                    : const EmptyContacts(),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasContacts) ...[
            FloatingActionButton(
              heroTag: 'deleteAll',
              backgroundColor: AppColors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              onPressed: _deleteAll,
              child: const Icon(Icons.delete),
            ),
            const SizedBox(height: 12),
          ],
          FloatingActionButton(
            heroTag: 'add',
            backgroundColor: AppColors.cream,
            foregroundColor: AppColors.navy,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            onPressed: _openAddSheet,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}