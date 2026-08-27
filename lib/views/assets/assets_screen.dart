import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/asset.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hrms_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_chip.dart';
import 'add_asset_dialog.dart';

class AssetsScreen extends StatefulWidget {
  const AssetsScreen({super.key});

  @override
  State<AssetsScreen> createState() => _AssetsScreenState();
}

class _AssetsScreenState extends State<AssetsScreen> {
  String _selectedStatus = 'All';

  void _showAssignDialog(CompanyAsset asset) {
    final hrms = Provider.of<HrmsProvider>(context, listen: false);
    final employees = hrms.employees;
    String selectedEmpId = employees.first.empId;
    String selectedEmpName = employees.first.fullName;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Assign Asset #${asset.tagId}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Select employee to assign "${asset.name}" to:'),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedEmpId,
                items: employees.map((e) {
                  return DropdownMenuItem(
                    value: e.empId,
                    child: Text('${e.fullName} (${e.department})'),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) {
                    final found = employees.firstWhere((e) => e.empId == val);
                    setDialogState(() {
                      selectedEmpId = found.empId;
                      selectedEmpName = found.fullName;
                    });
                  }
                },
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
                hrms.assignAsset(asset.id, selectedEmpId, selectedEmpName);
                Navigator.pop(ctx);
              },
              child: const Text('Assign Asset'),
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
    final isHr = auth.currentRole == UserRole.hr;

    final list = hrms.assets.where((a) {
      if (!isHr && a.assignedToEmpId != auth.currentUser?.id && a.assignedToEmpId != 'EMP-2026-102') {
        return false;
      }
      if (_selectedStatus == 'All') return true;
      return a.statusLabel.toLowerCase() == _selectedStatus.toLowerCase();
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Company Assets'),
      ),
      floatingActionButton: isHr
          ? FloatingActionButton.extended(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => const AddAssetDialog(),
                );
              },
              backgroundColor: AppColors.primary,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('ADD ASSET', style: TextStyle(color: Colors.white)),
            )
          : null,
      body: Column(
        children: [
          // Filter Row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: ['All', 'Assigned', 'Available', 'In Repair'].map((st) {
                final isSelected = _selectedStatus == st;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(st),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedStatus = st;
                      });
                    },
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : theme.textTheme.bodyMedium?.color,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('No assets found.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: list.length,
                    itemBuilder: (ctx, index) {
                      final asset = list[index];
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
                                    asset.tagId,
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  StatusChip(label: asset.statusLabel),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                asset.name,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Category: ${asset.category} • S/N: ${asset.serialNumber}',
                                style: theme.textTheme.bodySmall,
                              ),
                              if (asset.assignedToEmpName != null) ...[
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: theme.brightness == Brightness.dark
                                        ? AppColors.darkBackground
                                        : AppColors.lightSurfaceVariant,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.person_outline, size: 16, color: AppColors.primary),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Assigned to: ${asset.assignedToEmpName}',
                                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              if (isHr) ...[
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    if (asset.status == AssetStatus.available)
                                      Expanded(
                                        child: ElevatedButton.icon(
                                          onPressed: () => _showAssignDialog(asset),
                                          icon: const Icon(Icons.assignment_ind_outlined, size: 16),
                                          label: const Text('Assign Asset'),
                                        ),
                                      ),
                                    if (asset.status == AssetStatus.assigned) ...[
                                      Expanded(
                                        child: OutlinedButton.icon(
                                          onPressed: () {
                                            hrms.returnAsset(asset.id);
                                          },
                                          icon: const Icon(Icons.assignment_return_outlined, size: 16),
                                          label: const Text('Mark Returned'),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
