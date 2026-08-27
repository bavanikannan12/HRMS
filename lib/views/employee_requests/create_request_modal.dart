import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/leave_request.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hrms_provider.dart';
import '../../theme/app_colors.dart';

class CreateRequestModal extends StatefulWidget {
  const CreateRequestModal({super.key});

  @override
  State<CreateRequestModal> createState() => _CreateRequestModalState();
}

class _CreateRequestModalState extends State<CreateRequestModal> {
  final _formKey = GlobalKey<FormState>();
  RequestType _selectedType = RequestType.leave;
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _amountController = TextEditingController();

  DateTime _startDate = DateTime.now().add(const Duration(days: 1));
  DateTime _endDate = DateTime.now().add(const Duration(days: 3));

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final auth = Provider.of<AuthProvider>(context, listen: false);
      final hrms = Provider.of<HrmsProvider>(context, listen: false);

      final newReq = LeaveRequest(
        id: 'REQ-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        empId: auth.currentUser?.id ?? 'EMP-102',
        empName: auth.currentUser?.name ?? 'Alex Rivera',
        type: _selectedType,
        title: _titleController.text.trim(),
        description: _descController.text.trim(),
        startDate: _startDate,
        endDate: _endDate,
        createdAt: DateTime.now(),
        amount: double.tryParse(_amountController.text.trim()) ?? 0.0,
      );

      hrms.createRequest(newReq);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Request submitted successfully!'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Submit New Request',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<RequestType>(
                value: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Request Type',
                  prefixIcon: Icon(Icons.category_outlined),
                ),
                items: RequestType.values.map((t) {
                  final reqTemp = LeaveRequest(
                    id: '',
                    empId: '',
                    empName: '',
                    type: t,
                    title: '',
                    description: '',
                    startDate: DateTime.now(),
                    endDate: DateTime.now(),
                    createdAt: DateTime.now(),
                  );
                  return DropdownMenuItem(
                    value: t,
                    child: Text(reqTemp.typeLabel),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      _selectedType = val;
                    });
                  }
                },
              ),

              const SizedBox(height: 14),

              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Request Title',
                  prefixIcon: Icon(Icons.title_outlined),
                ),
                validator: (val) => val == null || val.trim().isEmpty ? 'Required field' : null,
              ),

              const SizedBox(height: 14),

              if (_selectedType == RequestType.reimbursement || _selectedType == RequestType.overtime)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: TextFormField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Claim Amount (\$)',
                      prefixIcon: Icon(Icons.attach_money_outlined),
                    ),
                    validator: (val) => val == null || val.trim().isEmpty ? 'Enter claim amount' : null,
                  ),
                ),

              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description / Reason',
                  prefixIcon: Icon(Icons.notes_outlined),
                ),
                validator: (val) => val == null || val.trim().isEmpty ? 'Provide description' : null,
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _submit,
                  child: const Text('SUBMIT REQUEST'),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
