// Cross-promotion strip shown at the bottom of every screen (same brands as the websites).
// Wired in through MaterialApp(builder: promoBuilder). Tap opens the link; X hides it until the app restarts.
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String _kSource = 'signalab';
const bool _kIslamic = false;

class _Promo {
  const _Promo(this.kicker, this.title, this.cta, this.url, this.icon, this.colors, this.accent);
  final String kicker, title, cta, url;
  final IconData icon;
  final List<Color> colors;
  final Color accent;
}

String _utm(String base) => '$base/?utm_source=$_kSource&utm_medium=app&utm_campaign=crosspromo';

final List<_Promo> _promos = <_Promo>[
  if (_kIslamic)
    _Promo('IqraQuest', 'Learn the Quran with qualified teachers', 'Find a teacher', _utm('https://iqraquest.com'),
        Icons.menu_book_rounded, const [Color(0xFF061F18), Color(0xFF0F5A43)], const Color(0xFFE2BA63)),
  _Promo('SwiftAza', 'Your crypto. Your keys.', 'Open SwiftAza', _utm('https://swiftaza.top'),
      Icons.account_balance_wallet_rounded, const [Color(0xFF000B07), Color(0xFF1C3D2E)], const Color(0xFF20BF99)),
  const _Promo('Free · updated daily', 'Join our Jobs WhatsApp Channel', 'Join',
      'https://whatsapp.com/channel/0029VabHgLZ7oQhdM44bQt14', Icons.chat_rounded,
      [Color(0xFF075E54), Color(0xFF25D366)], Colors.white),
  const _Promo('Telegram · free', 'Free forex and gold signals', 'Join',
      'https://t.me/forexsignalive', Icons.send_rounded, [Color(0xFF0A6AA1), Color(0xFF4CC3F5)], Colors.white),
  _Promo('SwiftForge', 'PHP and Laravel scripts you can ship this week', 'Browse', _utm('https://swiftforge.top'),
      Icons.code_rounded, const [Color(0xFF0B0F19), Color(0xFF3730A3)], const Color(0xFF818CF8)),
];

final ValueNotifier<bool> _visible = ValueNotifier<bool>(true);

/// Use as MaterialApp(builder: promoBuilder).
Widget promoBuilder(BuildContext context, Widget? child) {
  final c = child ?? const SizedBox.shrink();
  return ValueListenableBuilder<bool>(
    valueListenable: _visible,
    builder: (ctx, visible, _) {
      final keyboard = MediaQuery.of(ctx).viewInsets.bottom > 0;
      final show = visible && !keyboard;
      return Column(children: [
        Expanded(child: show ? MediaQuery.removePadding(context: ctx, removeBottom: true, child: c) : c),
        if (show) const _PromoStrip(),
      ]);
    },
  );
}

class _PromoStrip extends StatefulWidget {
  const _PromoStrip();
  @override
  State<_PromoStrip> createState() => _PromoStripState();
}

class _PromoStripState extends State<_PromoStrip> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();
  int _i = DateTime.now().minute % _promos.length;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 15), (_) {
      if (mounted) setState(() => _i = (_i + 1) % _promos.length);
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    _c.dispose();
    super.dispose();
  }

  Future<void> _open(_Promo p) async {
    try {
      await launchUrl(Uri.parse(p.url), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final p = _promos[_i];
    return Material(
      color: p.colors.last,
      child: SafeArea(
        top: false,
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: p.colors,
                begin: Alignment(-1 + 2 * _c.value, 0),
                end: Alignment(1 + 2 * _c.value, 0),
                tileMode: TileMode.mirror,
              ),
            ),
            padding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
            child: InkWell(
              onTap: () => _open(p),
              child: Row(children: [
                Icon(p.icon, color: p.accent, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                    Text(p.kicker.toUpperCase(),
                        maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: p.accent, fontSize: 9.5, fontWeight: FontWeight.w800, letterSpacing: 0.8)),
                    Text(p.title,
                        maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
                  ]),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: p.accent, borderRadius: BorderRadius.circular(99)),
                  child: Text(p.cta,
                      style: TextStyle(color: p.colors.first, fontSize: 12, fontWeight: FontWeight.w800)),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Hide',
                  onPressed: () => _visible.value = false,
                  icon: const Icon(Icons.close_rounded, size: 18, color: Colors.white70),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
