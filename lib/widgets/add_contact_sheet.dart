import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../core/app_colors.dart';
import '../models/contact_model.dart';
import 'safe_asset.dart';

class AddContactSheet extends StatefulWidget {
  const AddContactSheet({super.key});

  @override
  State<AddContactSheet> createState() => _AddContactSheetState();
}

class _AddContactSheetState extends State<AddContactSheet> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _picker = ImagePicker();
  ImageProvider? _image;

  @override
  void initState() {
    super.initState();
    // عشان الجزء اللي فوق يتحدث وإنت بتكتب
    _nameController.addListener(_refresh);
    _emailController.addListener(_refresh);
    _phoneController.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    final bytes = await picked.readAsBytes();
    if (!mounted) return;
    setState(() => _image = MemoryImage(bytes));
  }

  void _submit() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();

    if (name.isEmpty || email.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    Navigator.pop(
      context,
      ContactModel(name: name, email: email, phone: phone, image: _image),
    );
  }

  @override
  Widget build(BuildContext context) {
    // الشيت بيطلع مع الكيبورد
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPreview(),
            const SizedBox(height: 14),
            _buildField(
                _nameController, 'Enter User Name', TextInputType.name),
            const SizedBox(height: 10),
            _buildField(_emailController, 'Enter User Email',
                TextInputType.emailAddress),
            const SizedBox(height: 10),
            _buildField(
                _phoneController, 'Enter User Phone', TextInputType.phone),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.cream,
                  foregroundColor: AppColors.navy,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child:
                const Text('Enter user', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreview() {
    return Row(
      children: [
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            width: 115,
            height: 118,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white70, width: 1.2),
            ),
            clipBehavior: Clip.antiAlias,
            child: _image != null
                ? Image(
              image: _image!,
              fit: BoxFit.cover,
              width: 115,
              height: 118,
            )
                : const Padding(
              padding: EdgeInsets.all(22),
              child: SafeAsset(
                path: 'assets/images/image_placeholder.png',
                fallback: Icon(Icons.add_photo_alternate,
                    size: 50, color: AppColors.cream),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _previewText(
                _nameController.text.isEmpty
                    ? 'User Name'
                    : _nameController.text,
                underline: true,
              ),
              _previewText(
                _emailController.text.isEmpty
                    ? 'example@email.com'
                    : _emailController.text,
                underline: true,
              ),
              _previewText(
                _phoneController.text.isEmpty
                    ? '+200000000000'
                    : _phoneController.text,
                underline: false,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _previewText(String text, {required bool underline}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: underline
            ? const Border(bottom: BorderSide(color: Colors.white70))
            : null,
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.white, fontSize: 13),
      ),
    );
  }

  Widget _buildField(
      TextEditingController controller,
      String hint,
      TextInputType type,
      ) {
    return TextField(
      controller: controller,
      keyboardType: type,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70, fontSize: 14),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.white70),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cream, width: 1.5),
        ),
      ),
    );
  }
}