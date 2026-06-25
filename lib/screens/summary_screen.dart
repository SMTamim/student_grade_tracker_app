import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/grade_tracker_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Consumer<GradeTrackerProvider>(
      builder: (BuildContext context, GradeTrackerProvider tracker, _) {
        return ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            Text(
              'Result Summary',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'This summary updates automatically when subjects are added or removed.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 20),
            _SummaryCard(
              icon: Icons.format_list_numbered_outlined,
              title: 'Total Subjects',
              value: tracker.totalSubjects.toString(),
            ),
            _SummaryCard(
              icon: Icons.calculate_outlined,
              title: 'Average Mark',
              value: tracker.averageMark.toStringAsFixed(2),
            ),
            _SummaryCard(
              icon: Icons.workspace_premium_outlined,
              title: 'Overall Grade',
              value: tracker.totalSubjects == 0 ? 'N/A' : tracker.overallGrade,
            ),
            _SummaryCard(
              icon: Icons.check_circle_outline,
              title: 'Passing Subjects',
              value: tracker.passingSubjects.length.toString(),
            ),
          ],
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
              child: Icon(icon),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.secondary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
