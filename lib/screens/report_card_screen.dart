import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../utils/app_theme.dart';
import '../utils/shared_widgets.dart';

class ReportCardScreen extends StatelessWidget {
  final ReportCard reportCard;
  const ReportCardScreen({super.key, required this.reportCard});

  Color _gradeColor(String grade) {
    if (grade.startsWith('S')) return AppTheme.accent4;
    if (grade.startsWith('A')) return AppTheme.accent3;
    if (grade.startsWith('B')) return AppTheme.accent1;
    return AppTheme.accent5;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.bgGradient),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              pinned: true,
              backgroundColor: AppTheme.bgDeep,
              elevation: 0,
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textWhite),
              ),
              title: GradientText(
                'Friendship Report Card 📋',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                gradient: const LinearGradient(colors: [AppTheme.accent3, AppTheme.accent1]),
              ),
              centerTitle: true,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildHeader(reportCard),
                    const SizedBox(height: 20),
                    _buildGrades(reportCard),
                    const SizedBox(height: 20),
                    _buildRemarks(reportCard),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ReportCard rc) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppTheme.bgCard,
        border: Border.all(color: AppTheme.accent3.withOpacity(0.2)),
        boxShadow: [BoxShadow(color: AppTheme.accent3.withOpacity(0.08), blurRadius: 24)],
      ),
      child: Row(
        children: [
          Container(
            width: 56, height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(colors: [AppTheme.accent3, AppTheme.accent1]),
              boxShadow: [BoxShadow(color: AppTheme.accent3.withOpacity(0.3), blurRadius: 16)],
            ),
            child: const Center(child: Text('📋', style: TextStyle(fontSize: 26))),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rc.title,
                    style: const TextStyle(color: AppTheme.textWhite, fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(rc.subtitle,
                    style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
              ],
            ),
          ),
          Container(
            width: 62, height: 62,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(colors: [AppTheme.accent3, AppTheme.accent1]),
              boxShadow: [BoxShadow(color: AppTheme.accent3.withOpacity(0.4), blurRadius: 16, spreadRadius: 2)],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(rc.overallGrade,
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                const Text('Grade', style: TextStyle(color: Colors.white70, fontSize: 8)),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.15);
  }

  Widget _buildGrades(ReportCard rc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 14, left: 4),
          child: Text('Subject Grades',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
        ),
        ...rc.grades.asMap().entries.map((e) {
          final g = e.value;
          final color = _gradeColor(g.grade);
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: AppTheme.bgCard,
              border: Border.all(color: color.withOpacity(0.18)),
            ),
            child: Row(
              children: [
                // Grade badge
                Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: color.withOpacity(0.12),
                    border: Border.all(color: color.withOpacity(0.4)),
                  ),
                  child: Center(
                    child: Text(g.grade,
                        style: TextStyle(color: color, fontSize: 17, fontWeight: FontWeight.w900)),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(g.subject,
                          style: const TextStyle(color: AppTheme.textWhite, fontSize: 13, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text(g.remark,
                          style: const TextStyle(color: AppTheme.textMuted, fontSize: 11, height: 1.4)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: color.withOpacity(0.1),
                  ),
                  child: Text(g.marks, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ).animate(delay: Duration(milliseconds: 100 + e.key * 70)).fadeIn().slideX(begin: 0.08);
        }).toList(),
      ],
    );
  }

  Widget _buildRemarks(ReportCard rc) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppTheme.bgCard,
        border: Border.all(color: AppTheme.accent2.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            GlowDot(color: AppTheme.accent2, size: 10),
            const SizedBox(width: 10),
            const Text("Teacher's Remark",
                style: TextStyle(color: AppTheme.textWhite, fontSize: 15, fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 16),
          Text(rc.teacherRemark,
              style: const TextStyle(color: AppTheme.textLight, fontSize: 13, height: 1.8)),
          const SizedBox(height: 20),
          Divider(color: AppTheme.accent2.withOpacity(0.1)),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: Text(rc.principalSignature,
                style: TextStyle(color: AppTheme.textMuted, fontSize: 12, fontStyle: FontStyle.italic)),
          ),
        ],
      ),
    ).animate(delay: 700.ms).fadeIn().slideY(begin: 0.15);
  }
}
