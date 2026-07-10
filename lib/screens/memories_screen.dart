import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../utils/app_theme.dart';
import '../utils/shared_widgets.dart';

class MemoriesScreen extends StatelessWidget {
  final List<Memory> memories;
  const MemoriesScreen({super.key, required this.memories});

  Color _vibeColor(String vibe) {
    switch (vibe) {
      case 'Wholesome':   return AppTheme.accent3;
      case 'Funny':       return AppTheme.accent5;
      case 'Iconic':      return AppTheme.accent4;
      case 'Heartwarming':return const Color(0xFFF472B6);
      case 'Sweet':       return AppTheme.accent6;
      case 'Relatable':   return AppTheme.accent1;
      default:            return AppTheme.accent2;
    }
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
              leading: _BackButton(),
              title: GradientText(
                'Our Memories 🎞️',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                gradient: const LinearGradient(colors: [AppTheme.accent5, AppTheme.accent4]),
              ),
              centerTitle: true,
            ),

            // Big hero image - your favourite memory photo
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Stack(
                  children: [
                    AssetImageCard(
                      // ── Replace: 'assets/images/memories_hero.jpg'
                      assetPath: 'assets/images/timeline_header.png',
                      label: 'Best memory photo — replace this!',
                      height: 200,
                      borderRadius: 24,
                    ),
                    Positioned(
                      bottom: 16, left: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.black.withOpacity(0.5),
                          border: Border.all(color: Colors.white.withOpacity(0.1)),
                        ),
                        child: Text('${memories.length} Memories Captured 📸',
                            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 100.ms).scale(begin: const Offset(0.95, 0.95)),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => _MemoryCard(
                    memory: memories[i],
                    index: i,
                    color: _vibeColor(memories[i].vibe),
                  ),
                  childCount: memories.length,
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

class _MemoryCard extends StatefulWidget {
  final Memory memory;
  final int index;
  final Color color;
  const _MemoryCard({required this.memory, required this.index, required this.color});

  @override
  State<_MemoryCard> createState() => _MemoryCardState();
}

class _MemoryCardState extends State<_MemoryCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: AppTheme.bgCard,
          border: Border.all(color: widget.color.withOpacity(0.22)),
          boxShadow: [BoxShadow(color: widget.color.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 6))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Memory image — one per memory
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 350),
                crossFadeState: _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                firstChild: const SizedBox(height: 0),
                secondChild: AssetImageCard(
                  // ── Replace: 'assets/images/memory_${widget.memory.id}.jpg'
                  assetPath: 'assets/images/timeline_${widget.memory.id}.png',
                  label: '${widget.memory.title} — add your photo',
                  height: 180,
                  borderRadius: 0,
                ),
              ),

              // Header row
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 50, height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.color.withOpacity(0.12),
                        border: Border.all(color: widget.color.withOpacity(0.3)),
                      ),
                      child: Center(child: Text(widget.memory.emoji, style: const TextStyle(fontSize: 22))),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.memory.title,
                              style: const TextStyle(color: AppTheme.textWhite, fontSize: 14, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: widget.color.withOpacity(0.12),
                                ),
                                child: Text(widget.memory.vibe,
                                    style: TextStyle(color: widget.color, fontSize: 10, fontWeight: FontWeight.w700)),
                              ),
                              const SizedBox(width: 8),
                              Text(widget.memory.date,
                                  style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: _expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 300),
                      child: Icon(Icons.expand_more_rounded, color: widget.color, size: 22),
                    ),
                  ],
                ),
              ),

              // Story (only when expanded)
              AnimatedCrossFade(
                firstChild: const SizedBox(height: 0),
                secondChild: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Divider(color: widget.color.withOpacity(0.12)),
                      const SizedBox(height: 10),
                      Text(widget.memory.story,
                          style: const TextStyle(color: AppTheme.textLight, fontSize: 13, height: 1.8)),
                    ],
                  ),
                ),
                crossFadeState: _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 300),
              ),
            ],
          ),
        ),
      ).animate(delay: Duration(milliseconds: widget.index * 90)).fadeIn(duration: 500.ms).slideY(begin: 0.12),
    );
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => Navigator.pop(context),
      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textWhite),
    );
  }
}
