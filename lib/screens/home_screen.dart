import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../services/data_service.dart';
import '../utils/app_theme.dart';
import '../utils/shared_widgets.dart';
import 'timeline_screen.dart';
import 'reasons_screen.dart';
import 'report_card_screen.dart';
import 'memories_screen.dart';
import 'certificate_screen.dart';
import 'shayari_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  FriendshipData? _data;
  late AnimationController _floatCtrl;
  late AnimationController _rotCtrl;
  late AnimationController _pulseCtrl;

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat(reverse: true);
    _rotCtrl   = AnimationController(vsync: this, duration: const Duration(seconds: 20))..repeat();
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await DataService.loadData();
    if (mounted) setState(() => _data = data);
  }

  @override
  void dispose() {
    _floatCtrl.dispose();
    _rotCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: _data == null ? const _SplashLoader() : _buildBody(),
    );
  }

  Widget _buildBody() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: _buildHero()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          sliver: SliverToBoxAdapter(child: _buildSectionLabel('✦ What\'s Inside')),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          sliver: SliverGrid(
            delegate: SliverChildListDelegate(_buildMenuItems()),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.82,
            ),
          ),
        ),
        SliverToBoxAdapter(child: _buildFooter()),
        const SliverToBoxAdapter(child: SizedBox(height: 40)),
      ],
    );
  }

  Widget _buildHero() {
    return SizedBox(
      height: 420,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF020818), Color(0xFF061428), Color(0xFF020818)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Star field
          const StarField(count: 30),

          // Big glowing orbs
          Positioned(
            top: -60, left: -60,
            child: AnimatedBlob(size: 200, color: AppTheme.accent1.withOpacity(0.12), duration: const Duration(seconds: 5)),
          ),
          Positioned(
            top: 20, right: -40,
            child: AnimatedBlob(size: 160, color: AppTheme.accent2.withOpacity(0.1), duration: const Duration(seconds: 4)),
          ),
          Positioned(
            bottom: 30, left: 80,
            child: AnimatedBlob(size: 100, color: AppTheme.accent3.withOpacity(0.08), duration: const Duration(seconds: 3)),
          ),

          // Rotating ring
          Center(
            child: AnimatedBuilder(
              animation: _rotCtrl,
              builder: (_, __) => Transform.rotate(
                angle: _rotCtrl.value * 2 * 3.14159,
                child: Container(
                  width: 220, height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppTheme.accent1.withOpacity(0.08),
                      width: 1,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(top: 0, child: GlowDot(color: AppTheme.accent1, size: 6)),
                      Positioned(bottom: 0, child: GlowDot(color: AppTheme.accent2, size: 4)),
                      Positioned(right: 0, child: GlowDot(color: AppTheme.accent3, size: 5)),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Profile image area
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 50),

                // Profile image placeholder - REPLACE with your image
                AnimatedBuilder(
                  animation: _floatCtrl,
                  builder: (_, child) => Transform.translate(
                    offset: Offset(0, -8 * _floatCtrl.value),
                    child: child,
                  ),
                  child: _ProfileImage(),
                ).animate().scale(delay: 200.ms, duration: 700.ms, curve: Curves.elasticOut),

                const SizedBox(height: 20),

                // Names
                GradientText(
                  'Khushboo Mistry',
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: 0.3),
                  gradient: const LinearGradient(colors: [AppTheme.accent1, AppTheme.accent2]),
                ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.3),

                const SizedBox(height: 6),

                Text(
                  'Happy Best Friend Day! 💙',
                  style: TextStyle(color: AppTheme.textLight.withOpacity(0.8), fontSize: 14, letterSpacing: 0.5),
                ).animate().fadeIn(delay: 700.ms),

                const SizedBox(height: 14),

                // Tagline pill
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: AppTheme.accent1.withOpacity(0.1),
                    border: Border.all(color: AppTheme.accent1.withOpacity(0.25)),
                  ),
                  child: Text(
                    _data!.friendship.tagline,
                    style: TextStyle(color: AppTheme.accent1, fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ).animate().fadeIn(delay: 900.ms),

                const SizedBox(height: 18),
                _buildStats(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _StatPill(emoji: '💌', value: '42K+', label: 'Messages'),
        const SizedBox(width: 10),
        _StatPill(emoji: '🌙', value: '∞', label: 'Night Chats'),
        const SizedBox(width: 10),
        _StatPill(emoji: '📚', value: '21', label: 'Papers'),
      ],
    ).animate().fadeIn(delay: 1100.ms).slideY(begin: 0.2);
  }

  Widget _buildSectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: Text(
        text,
        style: TextStyle(
          color: AppTheme.accent1.withOpacity(0.6),
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 2,
        ),
      ),
    );
  }

  List<Widget> _buildMenuItems() {
    final items = [
      _MenuConfig('Friendship\nTimeline', '📅', AppTheme.menuGradients[0],
          () => _go(TimelineScreen(events: _data!.timeline))),
      _MenuConfig('Why You\'re\nMy BFF', '💌', AppTheme.menuGradients[1],
          () => _go(ReasonsScreen(reasons: _data!.reasons))),
      // _MenuConfig('Report\nCard', '📋', AppTheme.menuGradients[2],
      //     () => _go(ReportCardScreen(reportCard: _data!.reportCard))),
      // _MenuConfig('Our\nMemories', '🎞️', AppTheme.menuGradients[3],
      //     () => _go(MemoriesScreen(memories: _data!.memories))),
      _MenuConfig('Friendship\nCertificate', '🏆', AppTheme.menuGradients[4],
          () => _go(CertificateScreen(certificate: _data!.certificate))),
      _MenuConfig('Shayaris\n& Quotes', '✨', AppTheme.menuGradients[5],
          () => _go(ShayariScreen(shayaris: _data!.shayaris, quotes: _data!.quotes))),
    ];

    return items.asMap().entries.map((e) =>
      _MenuCard(config: e.value)
        .animate(delay: Duration(milliseconds: 200 + e.key * 80))
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.25, curve: Curves.easeOutCubic)
    ).toList();
  }

  Widget _buildFooter() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassDecor(tint: AppTheme.accent1, radius: 20),
      child: Row(
        children: [
          const Text('💙', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Made with love by Dhruv • VGEC 2026',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 12),
            ),
          ),
          AnimatedBuilder(
            animation: _pulseCtrl,
            builder: (_, __) => GlowDot(
              color: AppTheme.accent3,
              size: 8 + (_pulseCtrl.value * 2),
            ),
          ),
        ],
      ),
    ).animate(delay: 800.ms).fadeIn().slideY(begin: 0.1);
  }

  void _go(Widget screen) {
    Navigator.push(context, PageRouteBuilder(
      pageBuilder: (_, a, __) => screen,
      transitionsBuilder: (_, anim, __, child) => FadeTransition(
        opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut),
        child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero)
              .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: child,
        ),
      ),
      transitionDuration: const Duration(milliseconds: 350),
    ));
  }
}

// ── Profile Image widget ──────────────────────────────────────────
class _ProfileImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer glow ring
        Container(
          width: 120, height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [AppTheme.accent1.withOpacity(0.25), Colors.transparent],
            ),
          ),
        ),
        // Image circle
        Container(
          width: 100, height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.accent1.withOpacity(0.5), width: 2),
            boxShadow: [
              BoxShadow(color: AppTheme.accent1.withOpacity(0.3), blurRadius: 20, spreadRadius: 2),
            ],
          ),
          child: ClipOval(
            child: Container(
              child: Image.asset('assets/images/profile.png', fit: BoxFit.cover),
            )
            // Container(
            //   // ── REPLACE with: Image.asset('assets/images/profile.jpg', fit: BoxFit.cover) ──
            //   decoration: BoxDecoration(
            //     gradient: LinearGradient(
            //       colors: [AppTheme.accent1.withOpacity(0.2), AppTheme.accent2.withOpacity(0.3)],
            //       begin: Alignment.topLeft,
            //       end: Alignment.bottomRight,
            //     ),
            //   ),
            //   child: Column(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       Icon(Icons.person_rounded, color: AppTheme.accent1.withOpacity(0.6), size: 36),
            //       const SizedBox(height: 2),
            //       Text('Your\nPhoto', style: TextStyle(color: AppTheme.accent1.withOpacity(0.5), fontSize: 9), textAlign: TextAlign.center),
            //     ],
            //   ),
            // ),
          ),
        ),
      ],
    );
  }
}

// ── Stat pill ────────────────────────────────────────────────────
class _StatPill extends StatelessWidget {
  final String emoji, value, label;
  const _StatPill({required this.emoji, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppTheme.bgCard,
        border: Border.all(color: AppTheme.accent1.withOpacity(0.15)),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 3),
          Text(value, style: const TextStyle(color: AppTheme.textWhite, fontSize: 13, fontWeight: FontWeight.w800)),
          Text(label, style: TextStyle(color: AppTheme.textMuted, fontSize: 9, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

// ── Menu card ────────────────────────────────────────────────────
class _MenuConfig {
  final String title, emoji;
  final List<Color> colors;
  final VoidCallback onTap;
  const _MenuConfig(this.title, this.emoji, this.colors, this.onTap);
}

class _MenuCard extends StatefulWidget {
  final _MenuConfig config;
  const _MenuCard({super.key, required this.config});
  @override
  State<_MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<_MenuCard> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _down = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final c = widget.config;
    return GestureDetector(
      onTapDown: (_) { setState(() => _down = true); _ctrl.forward(); },
      onTapUp: (_) { setState(() => _down = false); _ctrl.reverse(); c.onTap(); },
      onTapCancel: () { setState(() => _down = false); _ctrl.reverse(); },
      child: AnimatedScale(
        scale: _down ? 0.94 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: AppTheme.bgCard,
            border: Border.all(color: c.colors[0].withOpacity(0.25), width: 1),
            boxShadow: [
              BoxShadow(color: c.colors[0].withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 6)),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                // Top-right glow orb
                Positioned(
                  top: -16, right: -16,
                  child: Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [c.colors[0].withOpacity(0.3), Colors.transparent],
                      ),
                    ),
                  ),
                ),
                // Bottom-left subtle accent
                Positioned(
                  bottom: -10, left: -10,
                  child: Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: c.colors[1].withOpacity(0.08),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Emoji with gradient mask
                      ShaderMask(
                        shaderCallback: (b) => LinearGradient(colors: c.colors).createShader(b),
                        child: Text(c.emoji, style: const TextStyle(fontSize: 34)),
                      ),
                      const Spacer(),
                      Text(
                        c.title,
                        style: const TextStyle(
                          color: AppTheme.textWhite,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Gradient underline
                      Container(
                        height: 3, width: 28,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                          gradient: LinearGradient(colors: c.colors),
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
    );
  }
}

// ── Splash loader ─────────────────────────────────────────────────
class _SplashLoader extends StatefulWidget {
  const _SplashLoader();
  @override
  State<_SplashLoader> createState() => _SplashLoaderState();
}

class _SplashLoaderState extends State<_SplashLoader> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.bgGradient),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) => Transform.scale(
                scale: 0.9 + (_ctrl.value * 0.1),
                child: const Text('💙', style: TextStyle(fontSize: 64)),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 120,
              child: LinearProgressIndicator(
                backgroundColor: AppTheme.bgCard,
                color: AppTheme.accent1,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 16),
            Text('Loading your friendship...', style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
