import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../models/task_model.dart';
import '../../providers/auth_provider.dart';
import '../../services/firestore_service.dart';

// Reports screen - shows task progress breakdown as a pie chart.
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = Provider.of<AuthProvider>(context, listen: false).user!.uid;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Progress Report')),
      body: StreamBuilder<List<TaskModel>>(
        stream: FirestoreService().getInternTasks(uid),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final tasks = snapshot.data!;
          final completed = tasks.where((t) => t.status == 'completed').length;
          final inProgress = tasks
              .where((t) => t.status == 'inProgress')
              .length;
          final pending = tasks.where((t) => t.status == 'pending').length;
          final int progress = tasks.isEmpty
              ? 0
              : (tasks.map((t) => t.progress).reduce((a, b) => a + b) /
                        tasks.length)
                    .round();
          final total = tasks.length;

          if (total == 0) {
            return Center(
              child: Text(
                'No tasks yet.',
                style: TextStyle(color: Colors.grey[500]),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Pie Chart ---
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Task Overview',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 200,
                        child: PieChart(
                          PieChartData(
                            sectionsSpace: 3,
                            centerSpaceRadius: 50,
                            sections: [
                              if (completed > 0)
                                PieChartSectionData(
                                  value: completed.toDouble(),
                                  color: Colors.green,
                                  title: '$completed',
                                  radius: 50,
                                  titleStyle: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              if (inProgress > 0)
                                PieChartSectionData(
                                  value: inProgress.toDouble(),
                                  color: AppColors.accent,
                                  title: '$inProgress',
                                  radius: 50,
                                  titleStyle: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              if (pending > 0)
                                PieChartSectionData(
                                  value: pending.toDouble(),
                                  color: Colors.grey,
                                  title: '$pending',
                                  radius: 50,
                                  titleStyle: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Legend
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _LegendItem(
                            color: Colors.green,
                            label: 'Completed ($completed)',
                          ),
                          const SizedBox(width: 16),
                          _LegendItem(
                            color: AppColors.accent,
                            label: 'In Progress ($inProgress)',
                          ),
                          const SizedBox(width: 16),
                          _LegendItem(
                            color: Colors.grey,
                            label: 'Pending ($pending)',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // --- Stats Cards ---
                Row(
                  children: [
                    _StatCard(
                      label: 'Total',
                      value: '$total',
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 12),
                    _StatCard(
                      label: 'Completed',
                      value: '$completed',
                      color: Colors.green,
                    ),
                    const SizedBox(width: 12),
                    _StatCard(
                      label: 'Progress',
                      value: '$progress%',
                      color: AppColors.accent,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 11, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}
