import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../utils/app_theme.dart';
import '../utils/shared_widgets.dart';

class CertificateScreen extends StatefulWidget {
  final Certificate certificate;
  const CertificateScreen({super.key, required this.certificate});
  @override
  State<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends State<CertificateScreen> with TickerProviderStateMixin {
  late AnimationController _shimmerCtrl;
  late AnimationController _floatCtrl;
  late AnimationController _rotCtrl;

  @override
  void initState() {
    super.initState();
    _shimmerCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();
    _floatCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);
    _rotCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 12))..repeat();
  }

  @override
  void dispose() { _shimmerCtrl.dispose(); _floatCtrl.dispose(); _rotCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final cert = widget.certificate;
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
                'Friendship Certificate 🏆',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                gradient: const LinearGradient(colors: [AppTheme.accent5, AppTheme.accent4]),
              ),
              centerTitle: true,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Floating seal
                    AnimatedBuilder(
                      animation: _floatCtrl,
                      builder: (_, __) => Transform.translate(
                        offset: Offset(0, -8 * _floatCtrl.value),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedBuilder(
                              animation: _rotCtrl,
                              builder: (_, __) => Transform.rotate(
                                angle: _rotCtrl.value * 2 * 3.14159,
                                child: Container(
                                  width: 100, height: 100,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppTheme.accent5.withOpacity(0.2),
                                      width: 1,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Text(cert.seal, style: const TextStyle(fontSize: 56)),
                          ],
                        ),
                      ),
                    ).animate().scale(delay: 200.ms, duration: 600.ms, curve: Curves.elasticOut),

                    const SizedBox(height: 24),
                    _buildCert(cert),
                    const SizedBox(height: 20),

                    // Recipient image
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.accent5.withOpacity(0.2)),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AssetImageCard(
                              // ── Replace: 'assets/images/certificate_photo.jpg'
                              assetPath: 'assets/images/timeline_header.png',
                              label: 'Your best photo — add it here for the certificate!',
                              height: 180,
                              borderRadius: 0,
                            ),
                            Container(
                              color: AppTheme.bgCard,
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  GlowDot(color: AppTheme.accent5, size: 8),
                                  const SizedBox(width: 10),
                                  Text('${cert.recipient} • ${cert.institution}',
                                      style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ).animate(delay: 300.ms).fadeIn().slideY(begin: 0.1),

                    const SizedBox(height: 20),
                    _buildAchievements(cert),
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

  Widget _buildCert(Certificate cert) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: AppTheme.bgCard,
        border: Border.all(color: AppTheme.accent5.withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(color: AppTheme.accent5.withOpacity(0.12), blurRadius: 40),
          BoxShadow(color: AppTheme.accent1.withOpacity(0.06), blurRadius: 60),
        ],
      ),
      child: Stack(
        children: [
          // Shimmer sweep
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _shimmerCtrl,
              builder: (_, __) => Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(27),
                  gradient: LinearGradient(
                    colors: [Colors.transparent, AppTheme.accent1.withOpacity(0.03), Colors.transparent],
                    stops: [(_shimmerCtrl.value - 0.3).clamp(0, 1), _shimmerCtrl.value, (_shimmerCtrl.value + 0.3).clamp(0, 1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),
          // Corner marks
          Positioned(top: 12, left: 12, child: _CornerMark()),
          Positioned(top: 12, right: 12, child: Transform.rotate(angle: 1.5708, child: _CornerMark())),
          Positioned(bottom: 12, left: 12, child: Transform.rotate(angle: -1.5708, child: _CornerMark())),
          Positioned(bottom: 12, right: 12, child: Transform.rotate(angle: 3.14159, child: _CornerMark())),

          Padding(
            padding: const EdgeInsets.fromLTRB(28, 40, 28, 28),
            child: Column(
              children: [
                // Title
                ShaderMask(
                  shaderCallback: (b) => const LinearGradient(
                    colors: [AppTheme.accent5, AppTheme.accent1, AppTheme.accent5],
                  ).createShader(b),
                  child: Text(
                    cert.title.toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 2.5),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 8),
                Container(height: 1, color: AppTheme.accent5.withOpacity(0.2)),
                const SizedBox(height: 20),

                Text(cert.subtitle,
                    style: const TextStyle(color: AppTheme.textMuted, fontSize: 13)),
                const SizedBox(height: 10),

                GradientText(
                  cert.recipient,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                  gradient: const LinearGradient(colors: [AppTheme.accent1, AppTheme.accent2]),
                ),
                const SizedBox(height: 6),
                Text('of ${cert.institution}',
                    style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
                const SizedBox(height: 24),

                Container(height: 1, color: AppTheme.accent5.withOpacity(0.15)),
                const SizedBox(height: 18),

                Text(cert.body,
                    style: const TextStyle(color: AppTheme.textLight, fontSize: 12, height: 1.9),
                    textAlign: TextAlign.center),

                const SizedBox(height: 22),
                Container(height: 1, color: AppTheme.accent5.withOpacity(0.15)),
                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(cert.date, style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
                      const SizedBox(height: 3),
                      GradientText(
                        cert.awardedBy,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                        gradient: const LinearGradient(colors: [AppTheme.accent4, AppTheme.accent6]),
                      ),
                    ]),
                    GlowDot(color: AppTheme.accent5, size: 14),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      const Text('Institution', style: TextStyle(color: AppTheme.textMuted, fontSize: 10)),
                      const SizedBox(height: 3),
                      Text(cert.institution,
                          style: const TextStyle(color: AppTheme.textLight, fontSize: 10),
                          textAlign: TextAlign.right),
                    ]),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).scale(begin: const Offset(0.92, 0.92), delay: 100.ms);
  }

  Widget _buildAchievements(Certificate cert) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: AppTheme.cardDecor(borderColor: AppTheme.accent4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            GlowDot(color: AppTheme.accent4, size: 10),
            const SizedBox(width: 10),
            const Text('Special Achievements',
                style: TextStyle(color: AppTheme.textWhite, fontSize: 15, fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 16),
          ...cert.achievements.asMap().entries.map((e) =>
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppTheme.accent4.withOpacity(0.06),
                border: Border.all(color: AppTheme.accent4.withOpacity(0.15)),
              ),
              child: Text(e.value, style: const TextStyle(color: AppTheme.textLight, fontSize: 13)),
            ).animate(delay: Duration(milliseconds: 400 + e.key * 80)).fadeIn().slideX(begin: 0.1),
          ),
        ],
      ),
    ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.15);
  }
}

class _CornerMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20, height: 20,
      child: Stack(
        children: [
          Positioned(left: 0, top: 0,
              child: Container(width: 12, height: 1.5, color: AppTheme.accent5.withOpacity(0.4))),
          Positioned(left: 0, top: 0,
              child: Container(width: 1.5, height: 12, color: AppTheme.accent5.withOpacity(0.4))),
        ],
      ),
    );
  }
}
