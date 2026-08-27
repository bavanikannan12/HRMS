import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/leave_request.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hrms_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_chip.dart';
import 'create_request_modal.dart';

class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key});

  @override
  State<RequestsScreen> createState() => _RequestsScreenState();
}

class _RequestsScreenState extends State<RequestsScreen> {
  String _selectedStatus = 'All';

  void _showHrActionDialog(LeaveRequest req) {
    final remarksController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Review Request #${req.id}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Employee: ${req.empName}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text('Type: ${req.typeLabel}'),
            const SizedBox(height: 4),
            Text('Title: ${req.title}'),
            const SizedBox(height: 8),
            Text(
              'Description:\n${req.description}',
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: remarksController,
              decoration: const InputDecoration(
                labelText: 'HR Remarks / Feedback',
                hintText: 'Enter approval or rejection notes...',
              ),
            ),
          ],
        ),
        actions: [
          OutlinedButton(
            onPressed: () {
              final hrms = Provider.of<HrmsProvider>(context, listen: false);
              hrms.updateRequestStatus(
                req.id,
                RequestStatus.rejected,
                remarksController.text.isEmpty
                    ? 'Request rejected.'
                    : remarksController.text,
              );
              Navigator.pop(ctx);
            },
            style: OutlinedButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('REJECT'),
          ),
          ElevatedButton(
            onPressed: () {
              final hrms = Provider.of<HrmsProvider>(context, listen: false);
              hrms.updateRequestStatus(
                req.id,
                RequestStatus.approved,
                remarksController.text.isEmpty
                    ? 'Approved by HR.'
                    : remarksController.text,
              );
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.success),
            child: const Text('APPROVE'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final auth = Provider.of<AuthProvider>(context);
    final hrms = Provider.of<HrmsProvider>(context);

    final isHr = auth.currentRole == UserRole.hr;

    // Filter requests
    final list = hrms.requests.where((r) {
      if (!isHr &&
          r.empId != auth.currentUser?.id &&
          r.empId != auth.currentUser?.employeeId) {
        return false;
      }
      if (_selectedStatus == 'All') return true;
      return r.statusLabel.toLowerCase() == _selectedStatus.toLowerCase();
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Employee Requests')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const CreateRequestModal(),
          );
        },
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('NEW REQUEST', style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          // Status Chips Filter Bar
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children:
                  ['All', 'Pending', 'Approved', 'Rejected', 'In Progress'].map(
                    (st) {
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
                            color: isSelected
                                ? Colors.white
                                : theme.textTheme.bodyMedium?.color,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    },
                  ).toList(),
            ),
          ),

          // Request items
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('No requests found.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: list.length,
                    itemBuilder: (ctx, index) {
                      final req = list[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: CustomCard(
                          onTap: isHr && req.status == RequestStatus.pending
                              ? () => _showHrActionDialog(req)
                              : null,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    req.typeLabel,
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  StatusChip(label: req.statusLabel),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                req.title,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (isHr) ...[
                                const SizedBox(height: 4),
                                Text(
                                  'Submitted by: ${req.empName}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 4),
                              Text(
                                req.description,
                                style: theme.textTheme.bodyMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (req.hrRemarks != null &&
                                  req.hrRemarks!.isNotEmpty) ...[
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
                                      const Icon(
                                        Icons.comment_outlined,
                                        size: 14,
                                        color: AppColors.primary,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          'HR Remarks: ${req.hrRemarks}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontStyle: FontStyle.italic,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              if (isHr &&
                                  req.status == RequestStatus.pending) ...[
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    onPressed: () => _showHrActionDialog(req),
                                    icon: const Icon(
                                      Icons.rate_review_outlined,
                                      size: 16,
                                    ),
                                    label: const Text('Review & Action'),
                                  ),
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
