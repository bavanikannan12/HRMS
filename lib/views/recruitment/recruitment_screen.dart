import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/recruitment.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hrms_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_chip.dart';
import 'add_job_dialog.dart';

class RecruitmentScreen extends StatefulWidget {
  const RecruitmentScreen({super.key});

  @override
  State<RecruitmentScreen> createState() => _RecruitmentScreenState();
}

class _RecruitmentScreenState extends State<RecruitmentScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _showCandidateStageDialog(Candidate candidate) {
    CandidateStage selected = candidate.stage;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Update Candidate: ${candidate.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: CandidateStage.values.map((st) {
              final cTemp = Candidate(
                id: '',
                jobId: '',
                jobTitle: '',
                name: '',
                email: '',
                phone: '',
                experience: '',
                stage: st,
                appliedDate: DateTime.now(),
              );
              return RadioListTile<CandidateStage>(
                title: Text(cTemp.stageLabel),
                value: st,
                groupValue: selected,
                onChanged: (val) {
                  if (val != null) {
                    setDialogState(() {
                      selected = val;
                    });
                  }
                },
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final hrms = Provider.of<HrmsProvider>(context, listen: false);
                hrms.updateCandidateStage(candidate.id, selected);
                Navigator.pop(ctx);
              },
              child: const Text('Update Stage'),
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recruitment Management'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: theme.textTheme.bodyMedium?.color,
          tabs: const [
            Tab(text: 'Job Openings'),
            Tab(text: 'Candidate Pipeline'),
          ],
        ),
      ),
      floatingActionButton: auth.currentRole == UserRole.hr
          ? FloatingActionButton.extended(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => const AddJobDialog(),
                );
              },
              backgroundColor: AppColors.primary,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('POST JOB', style: TextStyle(color: Colors.white)),
            )
          : null,
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab 1: Job Openings
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: hrms.jobOpenings.length,
            itemBuilder: (ctx, index) {
              final job = hrms.jobOpenings[index];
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
                            job.department.toUpperCase(),
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                          StatusChip(label: job.status),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        job.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Location: ${job.location} • Experience: ${job.experience}',
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.people_outline, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            'Openings: ${job.openings}',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          ),

          // Tab 2: Candidate Pipeline
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: hrms.candidates.length,
            itemBuilder: (ctx, index) {
              final candidate = hrms.candidates[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: CustomCard(
                  onTap: () => _showCandidateStageDialog(candidate),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.primary.withOpacity(0.15),
                        child: Text(
                          candidate.name[0],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              candidate.name,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              candidate.jobTitle,
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Exp: ${candidate.experience} • Rating: ${candidate.rating}★',
                              style: const TextStyle(fontSize: 11, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      StatusChip(label: candidate.stageLabel),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
