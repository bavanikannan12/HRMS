import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/credential.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hrms_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_chip.dart';

class CredentialsScreen extends StatelessWidget {
  const CredentialsScreen({super.key});

  void _showUploadDialog(BuildContext context) {
    final nameController = TextEditingController();
    String docType = 'Certificate';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Upload Credential / Document'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Document Name (e.g. Passport, Degree)',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: docType,
                decoration: const InputDecoration(labelText: 'Document Type'),
                items: ['ID Proof', 'Qualification', 'Contract', 'Certificate']
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setDialogState(() {
                      docType = val;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.primary,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.cloud_upload_outlined,
                      size: 32,
                      color: AppColors.primary,
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Tap to browse file (PDF / PNG / JPG)',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isNotEmpty) {
                  final hrms = Provider.of<HrmsProvider>(
                    context,
                    listen: false,
                  );
                  final auth = Provider.of<AuthProvider>(
                    context,
                    listen: false,
                  );
                  hrms.uploadCredential(
                    EmployeeCredential(
                      id: 'DOC-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
                      empId:
                          auth.currentUser?.employeeId ??
                          auth.currentUser?.id ??
                          '',
                      documentName: nameController.text.trim(),
                      documentType: docType,
                      uploadDate: DateTime.now(),
                      fileSize: '2.4 MB',
                      status: DocStatus.pending,
                    ),
                  );
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Document uploaded! Pending verification by HR.',
                      ),
                      backgroundColor: AppColors.success,
                    ),
                  );
                }
              },
              child: const Text('Upload Document'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final auth = Provider.of<AuthProvider>(context);
    final hrms = Provider.of<HrmsProvider>(context);

    final list = auth.currentUser?.isHr == true
        ? hrms.credentials
        : hrms.credentials
              .where(
                (doc) =>
                    doc.empId == auth.currentUser?.id ||
                    doc.empId == auth.currentUser?.employeeId,
              )
              .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Credentials & Documents')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showUploadDialog(context),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.upload_file, color: Colors.white),
        label: const Text('UPLOAD DOC', style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: list.length,
        itemBuilder: (ctx, index) {
          final doc = list[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        doc.documentType.toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                      StatusChip(label: doc.statusLabel),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    doc.documentName,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Uploaded: ${doc.uploadDate.day}/${doc.uploadDate.month}/${doc.uploadDate.year} • Size: ${doc.fileSize}',
                    style: theme.textTheme.bodySmall,
                  ),
                  if (doc.expiryDate != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Expires: ${doc.expiryDate!.day}/${doc.expiryDate!.month}/${doc.expiryDate!.year}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.warning,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Opening ${doc.documentName}...'),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.remove_red_eye_outlined,
                          size: 16,
                        ),
                        label: const Text('View Document'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
