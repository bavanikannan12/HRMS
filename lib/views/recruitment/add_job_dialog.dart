import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/recruitment.dart';
import '../../providers/hrms_provider.dart';

class AddJobDialog extends StatefulWidget {
  const AddJobDialog({super.key});

  @override
  State<AddJobDialog> createState() => _AddJobDialogState();
}

class _AddJobDialogState extends State<AddJobDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _deptController = TextEditingController(text: 'Engineering');
  final _locationController = TextEditingController(text: 'Remote / HQ');
  final _openingsController = TextEditingController(text: '1');
  final _expController = TextEditingController(text: '3+ Years');

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final hrms = Provider.of<HrmsProvider>(context, listen: false);
      final job = JobOpening(
        id: 'JOB-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        title: _titleController.text.trim(),
        department: _deptController.text.trim(),
        location: _locationController.text.trim(),
        openings: int.tryParse(_openingsController.text.trim()) ?? 1,
        experience: _expController.text.trim(),
        postedDate: DateTime.now(),
      );

      hrms.addJobOpening(job);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Post New Job Opening'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Job Title'),
                validator: (val) => val == null || val.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _deptController,
                decoration: const InputDecoration(labelText: 'Department'),
                validator: (val) => val == null || val.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: 'Location'),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _openingsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Openings'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: _expController,
                      decoration: const InputDecoration(labelText: 'Experience'),
                    ),
                  ),
                ],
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
          child: const Text('Post Job'),
        ),
      ],
    );
  }
}
