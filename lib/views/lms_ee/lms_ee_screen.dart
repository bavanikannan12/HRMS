import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/lms_ee.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hrms_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_card.dart';

class LmsEeScreen extends StatefulWidget {
  const LmsEeScreen({super.key});

  @override
  State<LmsEeScreen> createState() => _LmsEeScreenState();
}

class _LmsEeScreenState extends State<LmsEeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _showAddAnnouncementDialog() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('New Company Announcement'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Headline Title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: contentController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Announcement Details'),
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
              if (titleController.text.isNotEmpty) {
                final hrms = Provider.of<HrmsProvider>(context, listen: false);
                hrms.addAnnouncement(
                  Announcement(
                    id: 'ANN-${DateTime.now().millisecondsSinceEpoch}',
                    title: titleController.text.trim(),
                    content: contentController.text.trim(),
                    author: 'HR Management',
                    date: DateTime.now(),
                  ),
                );
                Navigator.pop(ctx);
              }
            },
            child: const Text('Publish'),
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('LMS & Engagement'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: theme.textTheme.bodyMedium?.color,
          tabs: const [
            Tab(text: 'Learning (LMS)'),
            Tab(text: 'Engagement Feed'),
          ],
        ),
      ),
      floatingActionButton: auth.currentRole == UserRole.hr && _tabController.index == 1
          ? FloatingActionButton.extended(
              onPressed: _showAddAnnouncementDialog,
              backgroundColor: AppColors.primary,
              icon: const Icon(Icons.campaign, color: Colors.white),
              label: const Text('POST UPDATE', style: TextStyle(color: Colors.white)),
            )
          : null,
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab 1: LMS Training Courses
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: hrms.courses.length,
            itemBuilder: (ctx, index) {
              final course = hrms.courses[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 14.0),
                child: CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            course.category.toUpperCase(),
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: course.isCompleted
                                  ? AppColors.success.withOpacity(0.15)
                                  : AppColors.warning.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              course.isCompleted ? 'COMPLETED' : 'IN PROGRESS',
                              style: TextStyle(
                                color: course.isCompleted ? AppColors.success : AppColors.warning,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        course.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Instructor: ${course.instructor} • Duration: ${course.duration}',
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Module ${course.completedModules} of ${course.totalModules}',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            '${(course.progress * 100).toInt()}%',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: course.progress,
                          minHeight: 6,
                          backgroundColor: theme.brightness == Brightness.dark
                              ? AppColors.darkBackground
                              : AppColors.lightSurfaceVariant,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            if (course.completedModules < course.totalModules) {
                              hrms.updateCourseProgress(
                                course.id,
                                course.completedModules + 1,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Downloading Certificate of Completion...'),
                                  backgroundColor: AppColors.success,
                                ),
                              );
                            }
                          },
                          icon: Icon(
                            course.isCompleted ? Icons.workspace_premium : Icons.play_circle_outline,
                            size: 18,
                          ),
                          label: Text(
                            course.isCompleted ? 'DOWNLOAD CERTIFICATE' : 'CONTINUE LEARNING',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // Tab 2: Engagement Feed & Polls
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Interactive Poll Widget
                if (hrms.polls.isNotEmpty) ...[
                  Text(
                    'Active Employee Poll',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.poll_outlined, color: AppColors.primary),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                hrms.polls.first.question,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ...hrms.polls.first.options.map((opt) {
                          final poll = hrms.polls.first;
                          final isVoted = poll.userVotedOptionId == opt.id;
                          final pct = poll.totalVotes == 0
                              ? 0.0
                              : opt.votes / poll.totalVotes;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: InkWell(
                              onTap: () {
                                hrms.votePoll(poll.id, opt.id);
                              },
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: isVoted
                                      ? AppColors.primary.withOpacity(0.15)
                                      : theme.brightness == Brightness.dark
                                          ? AppColors.darkBackground
                                          : AppColors.lightSurfaceVariant,
                                  borderRadius: BorderRadius.circular(10),
                                  border: isVoted
                                      ? Border.all(color: AppColors.primary)
                                      : null,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      opt.optionText,
                                      style: TextStyle(
                                        fontWeight: isVoted ? FontWeight.bold : FontWeight.normal,
                                      ),
                                    ),
                                    Text(
                                      '${opt.votes} votes (${(pct * 100).toInt()}%)',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // Company Announcements Feed
                Text(
                  'Company Announcements',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                ...hrms.announcements.map((ann) {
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
                                ann.category.toUpperCase(),
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                              Text(
                                '${ann.date.day}/${ann.date.month}/${ann.date.year}',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            ann.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ann.content,
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Posted by ${ann.author}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontStyle: FontStyle.italic,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
