import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/asset.dart';
import '../../providers/hrms_provider.dart';

class AddAssetDialog extends StatefulWidget {
  const AddAssetDialog({super.key});

  @override
  State<AddAssetDialog> createState() => _AddAssetDialogState();
}

class _AddAssetDialogState extends State<AddAssetDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _catController = TextEditingController(text: 'Laptop');
  final _serialController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final hrms = Provider.of<HrmsProvider>(context, listen: false);
      final asset = CompanyAsset(
        id: 'AST-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        tagId: 'AST-2026-${(100 + DateTime.now().second)}',
        name: _nameController.text.trim(),
        category: _catController.text.trim(),
        serialNumber: _serialController.text.trim(),
        status: AssetStatus.available,
      );

      hrms.addAsset(asset);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Add Company Asset'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Asset Name (e.g. MacBook Pro M3)'),
                validator: (val) => val == null || val.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _catController,
                decoration: const InputDecoration(labelText: 'Category (Laptop, Mobile, ID Card)'),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _serialController,
                decoration: const InputDecoration(labelText: 'Serial Number / Hardware ID'),
                validator: (val) => val == null || val.isEmpty ? 'Required' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Register Asset'),
        ),
      ],
    );
  }
}
