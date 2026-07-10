import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../utils/app_theme.dart';
import '../utils/shared_widgets.dart';

class TimelineScreen extends StatelessWidget {
  final List<TimelineEvent> events;
  const TimelineScreen({super.key, required this.events});

  Color _parseColor(String hex) {
    return Color(int.parse(hex.replaceFirst('#', 'FF'), radix: 16));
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
            // App bar
            SliverAppBar(
              pinned: true,
              backgroundColor: AppTheme.bgDeep,
              elevation: 0,
              leading: _BackButton(),
              title: GradientText(
                'Our Journey 📅',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                gradient: const LinearGradient(colors: [AppTheme.accent1, AppTheme.accent2]),
              ),
              centerTitle: true,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.bgDeep, AppTheme.bgDeep.withOpacity(0)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),

            // Header image - your friendship photo
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: AssetImageCard(
                  // ── Replace with: 'assets/images/timeline_header.jpg'
                  assetPath: 'assets/images/timeline_header.png',
                  label: 'Our friendship photo — replace this!',
                  height: 180,
                  borderRadius: 24,
                ).animate().fadeIn(delay: 100.ms).scale(begin: const Offset(0.95, 0.95)),
              ),
            ),

            // Timeline items
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => _TimelineItem(
                    event: events[i],
                    index: i,
                    color: _parseColor(events[i].color),
                    isLast: i == events.length - 1,
                  ),
                  childCount: events.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),
    );
  }
}

class _TimelineItem extends StatefulWidget {
  final TimelineEvent event;
  final int index;
  final Color color;
  final bool isLast;
  const _TimelineItem({required this.event, required this.index, required this.color, required this.isLast});

  @override
  State<_TimelineItem> createState() => _TimelineItemState();
}

class _TimelineItemState extends State<_TimelineItem> with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline spine
        SizedBox(
          width: 48,
          child: Column(
            children: [
              // Dot
              Container(
                width: 46, height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color.withOpacity(0.15),
                  border: Border.all(color: widget.color.withOpacity(0.5), width: 1.5),
                  boxShadow: [BoxShadow(color: widget.color.withOpacity(0.3), blurRadius: 12)],
                ),
                child: Center(
                  child: Text(widget.event.emoji, style: const TextStyle(fontSize: 20)),
                ),
              ),
              // Line
              if (!widget.isLast)
                Container(
                  width: 2, height: 60 + (_expanded ? 230 : 0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1),
                    gradient: LinearGradient(
                      colors: [widget.color.withOpacity(0.4), widget.color.withOpacity(0.05)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 14),

        // Card
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() => _expanded = !_expanded);
              _expanded ? _ctrl.forward() : _ctrl.reverse();
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppTheme.bgCard,
                border: Border.all(color: widget.color.withOpacity(0.22)),
                boxShadow: [BoxShadow(color: widget.color.withOpacity(0.08), blurRadius: 20)],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Column(
                  children: [
                    // Card header
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: widget.color.withOpacity(0.12),
                                ),
                                child: Text(
                                  widget.event.date,
                                  style: TextStyle(color: widget.color, fontSize: 11, fontWeight: FontWeight.w700),
                                ),
                              ),
                              const Spacer(),
                              AnimatedRotation(
                                turns: _expanded ? 0.5 : 0,
                                duration: const Duration(milliseconds: 300),
                                child: Icon(Icons.keyboard_arrow_down_rounded, color: widget.color, size: 22),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            widget.event.title,
                            style: const TextStyle(color: AppTheme.textWhite, fontSize: 15, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),

                    // Expandable: image + description
                    AnimatedCrossFade(
                      duration: const Duration(milliseconds: 350),
                      crossFadeState: _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                      firstChild: const SizedBox(height: 0),
                      secondChild: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Image slot for this moment
                          AssetImageCard(
                            // ── Replace with your image: 'assets/images/timeline_${widget.event.id}.jpg'
                            assetPath: 'assets/images/timeline_${widget.event.id}.png',
                            label: '${widget.event.title} — add your photo here',
                            height: 160,
                            borderRadius: 0,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              widget.event.description,
                              style: const TextStyle(color: AppTheme.textLight, fontSize: 13, height: 1.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    ).animate(delay: Duration(milliseconds: widget.index * 90)).fadeIn(duration: 500.ms).slideX(begin: -0.1);
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => Navigator.pop(context),
      icon: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppTheme.bgCard,
          border: Border.all(color: AppTheme.accent1.withOpacity(0.2)),
        ),
        child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textWhite, size: 16),
      ),
    );
  }
}
