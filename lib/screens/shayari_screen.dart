import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../utils/app_theme.dart';
import '../utils/shared_widgets.dart';

class ShayariScreen extends StatefulWidget {
  final List<Shayari> shayaris;
  final List<Quote> quotes;
  const ShayariScreen({super.key, required this.shayaris, required this.quotes});
  @override
  State<ShayariScreen> createState() => _ShayariScreenState();
}

class _ShayariScreenState extends State<ShayariScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() { _tab.dispose(); super.dispose(); }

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
                padding: const EdgeInsets.fromLTRB(8, 14, 8, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textWhite),
                    ),
                    Expanded(
                      child: GradientText(
                        'Shayaris & Quotes ✨',
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                        gradient: const LinearGradient(colors: [AppTheme.accent3, AppTheme.accent1]),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Tab bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppTheme.bgCard,
                border: Border.all(color: AppTheme.accent1.withOpacity(0.12)),
              ),
              child: TabBar(
                controller: _tab,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(colors: [AppTheme.accent1, AppTheme.accent2]),
                  boxShadow: [BoxShadow(color: AppTheme.accent1.withOpacity(0.3), blurRadius: 8)],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: AppTheme.textMuted,
                dividerColor: Colors.transparent,
                labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                tabs: const [
                  Tab(text: '📜 Shayaris'),
                  Tab(text: '💬 Quotes'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: TabBarView(
                controller: _tab,
                children: [
                  _ShayariList(shayaris: widget.shayaris),
                  _QuotesList(quotes: widget.quotes),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShayariList extends StatelessWidget {
  final List<Shayari> shayaris;
  const _ShayariList({required this.shayaris});

  Color _typeColor(String type) {
    switch (type) {
      case 'funny': return AppTheme.accent5;
      case 'sweet': return AppTheme.accent4;
      case 'deep':  return AppTheme.accent2;
      default:      return AppTheme.accent1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      physics: const BouncingScrollPhysics(),
      itemCount: shayaris.length,
      itemBuilder: (ctx, i) {
        final s = shayaris[i];
        return _ShayariCard(shayari: s, color: _typeColor(s.type), index: i);
      },
    );
  }
}

class _ShayariCard extends StatefulWidget {
  final Shayari shayari;
  final Color color;
  final int index;
  const _ShayariCard({required this.shayari, required this.color, required this.index});
  @override
  State<_ShayariCard> createState() => _ShayariCardState();
}

class _ShayariCardState extends State<_ShayariCard> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: AppTheme.bgCard,
        border: Border.all(color: widget.color.withOpacity(0.2)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            // Left accent bar
            Positioned(
              left: 0, top: 0, bottom: 0,
              child: Container(
                width: 3,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(22)),
                  color: widget.color,
                  boxShadow: [BoxShadow(color: widget.color.withOpacity(0.5), blurRadius: 8)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: widget.color.withOpacity(0.12),
                      ),
                      child: Text(
                        widget.shayari.type.toUpperCase(),
                        style: TextStyle(color: widget.color, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        setState(() => _liked = !_liked);
                        HapticFeedback.lightImpact();
                      },
                      child: AnimatedScale(
                        scale: _liked ? 1.4 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        child: Text(_liked ? '❤️' : '🤍', style: const TextStyle(fontSize: 20)),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  Text(
                    '"',
                    style: TextStyle(color: widget.color, fontSize: 38, height: 0.5, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.shayari.text,
                    style: const TextStyle(color: AppTheme.textLight, fontSize: 14, height: 2.0),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      '— ${widget.shayari.author}',
                      style: TextStyle(color: widget.color.withOpacity(0.7), fontSize: 11, fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: Duration(milliseconds: widget.index * 70)).fadeIn(duration: 400.ms).slideY(begin: 0.08);
  }
}

class _QuotesList extends StatelessWidget {
  final List<Quote> quotes;
  const _QuotesList({required this.quotes});

  @override
  Widget build(BuildContext context) {
    final gradients = AppTheme.menuGradients;
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      physics: const BouncingScrollPhysics(),
      itemCount: quotes.length,
      itemBuilder: (ctx, i) {
        final q = quotes[i];
        final colors = gradients[i % gradients.length];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: AppTheme.bgCard,
            border: Border.all(color: colors[0].withOpacity(0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (b) => LinearGradient(colors: colors).createShader(b),
                child: const Text('"', style: TextStyle(color: Colors.white, fontSize: 44, height: 0.7, fontWeight: FontWeight.w900)),
              ),
              const SizedBox(height: 12),
              Text(q.quote,
                  style: const TextStyle(color: AppTheme.textWhite, fontSize: 15, height: 1.65, fontWeight: FontWeight.w500)),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: colors[0].withOpacity(0.08),
                  border: Border.all(color: colors[0].withOpacity(0.15)),
                ),
                child: Text(q.context, style: TextStyle(color: colors[0], fontSize: 11, fontStyle: FontStyle.italic)),
              ),
            ],
          ),
        ).animate(delay: Duration(milliseconds: i * 90)).fadeIn().slideY(begin: 0.08);
      },
    );
  }
}
