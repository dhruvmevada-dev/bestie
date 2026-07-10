import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../utils/app_theme.dart';
import '../utils/shared_widgets.dart';

class ReasonsScreen extends StatefulWidget {
  final List<Reason> reasons;
  const ReasonsScreen({super.key, required this.reasons});
  @override
  State<ReasonsScreen> createState() => _ReasonsScreenState();
}

class _ReasonsScreenState extends State<ReasonsScreen> {
  int _current = 0;
  final PageController _pageCtrl = PageController(viewportFraction: 0.84);

  final _colors = AppTheme.menuGradients;

  @override
  void dispose() { _pageCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.bgGradient),
        child: Column(
          children: [
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textWhite),
                    ),
                    const Expanded(
                      child: Text('Why You\'re My BFF 💌',
                          style: TextStyle(color: AppTheme.textWhite, fontSize: 17, fontWeight: FontWeight.w700),
                          textAlign: TextAlign.center),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
            ),

            // Counter + progress
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${_current + 1} of ${widget.reasons.length}',
                          style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
                      Text('${((_current + 1) / widget.reasons.length * 100).round()}% explored',
                          style: TextStyle(color: AppTheme.accent1.withOpacity(0.6), fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (_current + 1) / widget.reasons.length,
                      backgroundColor: AppTheme.bgCard,
                      color: AppTheme.accent1,
                      minHeight: 3,
                    ),
                  ),
                ],
              ),
            ).animate(key: ValueKey(_current)).fadeIn(duration: 200.ms),

            const SizedBox(height: 16),

            // Cards
            Expanded(
              child: PageView.builder(
                controller: _pageCtrl,
                itemCount: widget.reasons.length,
                onPageChanged: (i) => setState(() => _current = i),
                itemBuilder: (ctx, i) {
                  final isActive = i == _current;
                  return AnimatedScale(
                    scale: isActive ? 1.0 : 0.88,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    child: _ReasonCard(
                      reason: widget.reasons[i],
                      colors: _colors[i % _colors.length],
                    ),
                  );
                },
              ),
            ),

            // Hint
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.touch_app_outlined, color: AppTheme.textMuted, size: 14),
                  const SizedBox(width: 6),
                  Text('Tap card to flip  •  Swipe to explore',
                      style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
                ],
              ),
            ),

            // Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.reasons.length, (i) =>
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: i == _current ? 22 : 5,
                  height: 5,
                  margin: const EdgeInsets.symmetric(horizontal: 2.5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color: i == _current ? AppTheme.accent1 : AppTheme.textMuted.withOpacity(0.3),
                    boxShadow: i == _current
                        ? [BoxShadow(color: AppTheme.accent1.withOpacity(0.5), blurRadius: 6)]
                        : null,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

class _ReasonCard extends StatefulWidget {
  final Reason reason;
  final List<Color> colors;
  const _ReasonCard({required this.reason, required this.colors});
  @override
  State<_ReasonCard> createState() => _ReasonCardState();
}

class _ReasonCardState extends State<_ReasonCard> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _flipped = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 450));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _flip() {
    _flipped ? _ctrl.reverse() : _ctrl.forward();
    setState(() => _flipped = !_flipped);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _flip,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) {
          final angle = _ctrl.value * math.pi;
          final isBack = angle > math.pi / 2;
          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            alignment: Alignment.center,
            child: Transform(
              transform: Matrix4.identity()..rotateY(isBack ? math.pi : 0),
              alignment: Alignment.center,
              child: isBack ? _buildBack() : _buildFront(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFront() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: widget.colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [BoxShadow(color: widget.colors[0].withOpacity(0.35), blurRadius: 30, offset: const Offset(0, 12))],
      ),
      child: Stack(
        children: [
          // Pattern circles
          ...List.generate(4, (i) => Positioned(
            right: -10.0 + i * 20,
            bottom: -20.0 + i * 25,
            child: Container(
              width: 90.0 - i * 16,
              height: 90.0 - i * 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.04 + i * 0.02),
              ),
            ),
          )),
          // Number badge
          Positioned(
            top: 22, left: 22,
            child: Container(
              width: 38, height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.2),
              ),
              child: Center(
                child: Text('#${widget.reason.id}',
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
              ),
            ),
          ),
          // Flip hint
          Positioned(
            top: 22, right: 22,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white.withOpacity(0.2),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('flip', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
                  SizedBox(width: 3),
                  Text('✨', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(widget.reason.emoji, style: const TextStyle(fontSize: 58)),
                  const SizedBox(height: 24),
                  Text(
                    widget.reason.reason,
                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800, height: 1.3),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBack() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: AppTheme.bgCard,
        border: Border.all(color: widget.colors[0].withOpacity(0.35), width: 1.5),
        boxShadow: [BoxShadow(color: widget.colors[0].withOpacity(0.15), blurRadius: 30)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ShaderMask(
              shaderCallback: (b) => LinearGradient(colors: widget.colors).createShader(b),
              child: Text(widget.reason.emoji, style: const TextStyle(fontSize: 50, color: Colors.white)),
            ),
            const SizedBox(height: 24),
            ShaderMask(
              shaderCallback: (b) => LinearGradient(colors: widget.colors).createShader(b),
              child: Text(
                '"',
                style: const TextStyle(fontSize: 48, color: Colors.white, height: 0.6, fontWeight: FontWeight.w900),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.reason.detail,
              style: const TextStyle(color: AppTheme.textLight, fontSize: 16, height: 1.75),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 1, width: 40,
                  color: widget.colors[0].withOpacity(0.3),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text('— Dhruv 💙',
                      style: TextStyle(color: widget.colors[0], fontSize: 13, fontStyle: FontStyle.italic)),
                ),
                Container(
                  height: 1, width: 40,
                  color: widget.colors[0].withOpacity(0.3),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
