import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/screening_result.dart';
import '../../../data/services/hive_service.dart';
import 'screening_detail_screen.dart';
import '../../../core/i18n/language_controller.dart';

class ScreeningHistoryScreen extends StatefulWidget {
  const ScreeningHistoryScreen({super.key});

  @override
  State<ScreeningHistoryScreen> createState() => _ScreeningHistoryScreenState();
}

class _ScreeningHistoryScreenState extends State<ScreeningHistoryScreen> {
  List<ScreeningResult> _results = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  void _loadHistory() {
    final history = HiveService.getAllScreeningResults();
    setState(() {
      _results = history;
    });
  }

  Color _getRiskColor(String riskLevel) {
    if (riskLevel.contains('HIGH')) return AppColors.danger;
    if (riskLevel.contains('MEDIUM')) return AppColors.warning;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('Tala ng mga Screening', 'Screening Records')),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textDark,
        elevation: 0,
      ),
      backgroundColor: AppColors.background,
      body: _results.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history_rounded,
                    size: 64,
                    color: AppColors.textMuted,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    tr(
                      'Wala pang nakatalang screening result.',
                      'No screening results recorded yet.',
                    ),
                    style: TextStyle(color: AppColors.textMuted),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _results.length,
              itemBuilder: (context, index) {
                final item = _results[index];
                final color = _getRiskColor(item.riskLevel);
                final formattedDate =
                    '${item.date.day}/${item.date.month}/${item.date.year}';
                final isADHD = item.type == ScreeningResult.typeADHD;
                final testColor = isADHD
                    ? AppColors.vanderbiltBlue
                    : AppColors.logoGreen;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: color.withValues(alpha: 0.15),
                      child: Text(
                        '${item.score}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ),
                    title: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: testColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            isADHD ? 'Vanderbilt' : 'M-CHAT-R',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: testColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item.riskLabel,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Text(
                      trArgs(
                        'Petsa: {date} • {count} na Tanong',
                        'Date: {date} • {count} Questions',
                        {'date': formattedDate, 'count': item.answers.length},
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ScreeningDetailScreen(result: item),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
