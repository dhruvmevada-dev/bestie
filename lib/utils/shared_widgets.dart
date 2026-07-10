import 'package:flutter/material.dart';
import 'app_theme.dart';

/// Drop-in image placeholder. Replace assetPath with your actual asset.
/// Usage: AssetImageCard(assetPath: 'assets/images/memory_1.jpg', label: 'First Day')
class AssetImageCard extends StatelessWidget {
  final String assetPath;
  final String? label;
  final double height;
  final double borderRadius;
  final BoxFit fit;

  const AssetImageCard({
    super.key,
    required this.assetPath,
    this.label,
    this.height = 200,
    this.borderRadius = 20,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Stack(
        children: [
          // ── REPLACE THIS with: Image.asset(assetPath, ...) once you add your images ──
          // _PlaceholderImage(height: height, label: label ?? assetPath),
          // When ready, use:
          Image.asset(
            assetPath,
            height: height,
            width: double.infinity,
            fit: fit,
            errorBuilder: (_, __, ___) => _PlaceholderImage(height: height, label: assetPath),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  final double height;
  final String label;
  const _PlaceholderImage({required this.height, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.accent1.withOpacity(0.12),
            AppTheme.accent2.withOpacity(0.18),
            AppTheme.accent3.withOpacity(0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_photo_alternate_outlined, color: AppTheme.accent1.withOpacity(0.5), size: 36),
          const SizedBox(height: 10),
          Text(
            '📸 Add Your Photo',
            style: TextStyle(color: AppTheme.accent1.withOpacity(0.7), fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              label,
              style: TextStyle(color: AppTheme.textMuted.withOpacity(0.7), fontSize: 10),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// Shimmer loading effect
class ShimmerBox extends StatefulWidget {
  final double width, height;
  final double radius;
  const ShimmerBox({super.key, required this.width, required this.height, this.radius = 12});

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..repeat();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.radius),
          gradient: LinearGradient(
            colors: [
              AppTheme.bgCard,
              AppTheme.accent1.withOpacity(0.08),
              AppTheme.bgCard,
            ],
            stops: [_ctrl.value - 0.3, _ctrl.value, _ctrl.value + 0.3],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
      ),
    );
  }
}

/// Glowing dot decoration
class GlowDot extends StatelessWidget {
  final Color color;
  final double size;
  const GlowDot({super.key, required this.color, this.size = 8});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [BoxShadow(color: color.withOpacity(0.6), blurRadius: size * 1.5, spreadRadius: size * 0.3)],
      ),
    );
  }
}

/// Gradient text helper
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;
  const GradientText(this.text, {super.key, required this.style, required this.gradient});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(bounds),
      child: Text(text, style: style.copyWith(color: Colors.white)),
    );
  }
}

/// Animated pulsing background blob
class AnimatedBlob extends StatefulWidget {
  final double size;
  final Color color;
  final Duration duration;
  const AnimatedBlob({super.key, required this.size, required this.color, this.duration = const Duration(seconds: 3)});

  @override
  State<AnimatedBlob> createState() => _AnimatedBlobState();
}

class _AnimatedBlobState extends State<AnimatedBlob> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration)..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.8, end: 1.2).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: widget.size * _anim.value,
        height: widget.size * _anim.value,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.color,
          boxShadow: [BoxShadow(color: widget.color.withOpacity(0.4), blurRadius: widget.size * 0.5)],
        ),
      ),
    );
  }
}

/// Star field background
class StarField extends StatelessWidget {
  final int count;
  const StarField({super.key, this.count = 20});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: List.generate(count, (i) {
        final x = (i * 37.3 + 11) % size.width;
        final y = (i * 61.7 + 23) % size.height;
        final s = 1.0 + (i % 3) * 0.5;
        return Positioned(
          left: x, top: y,
          child: _TwinkleStar(size: s, delay: Duration(milliseconds: i * 120)),
        );
      }),
    );
  }
}

class _TwinkleStar extends StatefulWidget {
  final double size;
  final Duration delay;
  const _TwinkleStar({required this.size, required this.delay});

  @override
  State<_TwinkleStar> createState() => _TwinkleStarState();
}

class _TwinkleStarState extends State<_TwinkleStar> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))..repeat(reverse: true);
    Future.delayed(widget.delay, () { if (mounted) _ctrl.forward(); });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Opacity(
        opacity: 0.15 + (_ctrl.value * 0.5),
        child: Container(
          width: widget.size, height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.white.withOpacity(0.5), blurRadius: 2)],
          ),
        ),
      ),
    );
  }
}
