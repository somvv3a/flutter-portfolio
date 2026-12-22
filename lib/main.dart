import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'tokens.dart';

void main() => runApp(const PortfolioApp());

class Project {
  final String slug;
  final String repo;
  final String ar;
  final String en;
  final String descAr;
  final String descEn;
  final List<String> stack;
  const Project(this.slug, this.repo, this.ar, this.en, this.descAr, this.descEn, this.stack);
}

const List<Project> kProjects = [
  Project('masroofy', 'masroofy', 'مصاريفي', 'Masroofy',
      'مصروفات شهرية بميزانية وفئات وتقارير، بحساب حقيقي وبياناتك محفوظة على السيرفر.',
      'Monthly expenses with budget, categories and reports, on a real account with your data stored on the server.',
      ['Flutter', 'Dart', 'Firebase']),
  Project('prayer', 'mawaqit', 'مواقيت', 'Mawaqit',
      'مواقيت الصلاة لمدن مصر مع عدّاد تنازلي وتاريخ هجري من Aladhan API.',
      'Prayer times for Egyptian cities with a live countdown and Hijri date from the Aladhan API.',
      ['Flutter', 'REST API', 'http']),
  Project('workout', 'tamarini', 'تمريني', 'Tamarini',
      'خطط تمرين وجلسة مباشرة بمؤقّت راحة وتتبّع للمجموعات.',
      'Workout plans and a live session with a rest timer and set tracking.',
      ['Flutter', 'Dart', 'Firebase']),
  Project('food', 'matami', 'مطعم النخيل', 'Palm Restaurant',
      'قائمة طعام بفئات، تفاصيل صنف، وسلة بكميات وإجمالي.',
      'A menu with categories, item detail, and a cart with quantities and totals.',
      ['Flutter', 'State management']),
  Project('notes', 'mothakirat', 'مذكراتي', 'Notes',
      'ملاحظات بتصنيفات وبحث وتثبيت، بحساب وبياناتك محفوظة على السيرفر.',
      'Notes with tags, search and pinning, on a real account with your data on the server.',
      ['Flutter', 'Firebase']),
  Project('quiz', 'ikhtibar', 'اختبار', 'Quiz',
      'كويز عربي بثلاث مواضيع ومؤقّت لكل سؤال ومراجعة نتيجة.',
      'An Arabic quiz with three topics, a per-question timer and a result review.',
      ['Flutter', 'Dart', 'Firebase']),
  Project('weather', 'taqs', 'طقس', 'Weather',
      'حالة الجو وستة أيام قدام من Open-Meteo مع بحث المدن.',
      'Live conditions and a six-day forecast from Open-Meteo, with city search.',
      ['Flutter', 'REST API', 'http']),
  Project('qr', 'qartas', 'قرطاس', 'Qartas',
      'مولّد رموز QR بألوان وأنواع وسجل محفوظ على حسابك.',
      'QR generator with colour presets, kinds, and your history saved to your account.',
      ['Flutter', 'qr_flutter', 'Firebase']),
];

const Map<String, Map<String, String>> kStrings = {
  'ar': {
    'name': 'إسماعيل محمد',
    'role': 'مطوّر تطبيقات فلاتر',
    'hero1': 'أبني تطبيقات',
    'hero2': 'عربية',
    'hero3': 'بإحساس سينمائي.',
    'lead': 'ثمانية تطبيقات فلاتر شغّالة دلوقتي، كل واحد بحساب حقيقي وبياناتك محفوظة على السيرفر. افتح أي ديمو وجرّبه من المتصفح، وشوف الكود على جيت هاب.',
    'cta1': 'شوف المشاريع',
    'cta2': 'تواصل معايا',
    'projects': 'المشاريع',
    'projectsSub': 'كل تطبيق مبني بالكامل: واجهة، حالة، وحساب حقيقي ببيانات على السيرفر.',
    'demo': 'الديمو',
    'code': 'الكود',
    'skills': 'المهارات',
    'skillsSub': 'اللي بستخدمه فعلاً في الشغل.',
    'contact': 'تواصل',
    'contactLead': 'متاح لشغل فلاتر: تطبيق جديد، شاشات، أو تحسين تطبيق موجود.',
    'whatsapp': 'واتساب',
    'email': 'الإيميل',
    'footer': 'إسماعيل محمد · تطبيقات فلاتر',
  },
  'en': {
    'name': 'Ismail Mohamed',
    'role': 'Flutter developer',
    'hero1': 'I build',
    'hero2': 'Arabic apps',
    'hero3': 'with a cinematic feel.',
    'lead': 'Eight Flutter apps running today, each with a real account and your data stored on the server. Open any demo and try it in the browser, then read the code on GitHub.',
    'cta1': 'See the work',
    'cta2': 'Get in touch',
    'projects': 'Projects',
    'projectsSub': 'Every app is built end to end: UI, state, and real storage or an API.',
    'demo': 'Live demo',
    'code': 'Code',
    'skills': 'Skills',
    'skillsSub': 'What I actually use.',
    'contact': 'Contact',
    'contactLead': 'Available for Flutter work: a new app, screens, or improving an existing one.',
    'whatsapp': 'WhatsApp',
    'email': 'Email',
    'footer': 'Ismail Mohamed · Flutter apps',
  },
};

class Lang extends ChangeNotifier {
  static final Lang instance = Lang._();
  Lang._();
  bool ar = true;
  Map<String, String> get s => kStrings[ar ? 'ar' : 'en']!;
  void toggle() {
    ar = !ar;
    notifyListeners();
  }
}

class ScrollScope extends InheritedWidget {
  final ScrollController controller;
  const ScrollScope({super.key, required this.controller, required super.child});
  static ScrollController? of(BuildContext c) => c.dependOnInheritedWidgetOfExactType<ScrollScope>()?.controller;
  @override
  bool updateShouldNotify(ScrollScope old) => old.controller != controller;
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ismail Mohamed · Flutter',
      debugShowCheckedModeBanner: false,
      theme: siteTheme(),
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        // The motion on this site plays for everyone: never let the device's
        // reduced-motion / accessible-navigation flags switch it off.
        return MediaQuery(
          data: mq.copyWith(disableAnimations: false, accessibleNavigation: false),
          child: child!,
        );
      },
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Lang.instance,
      builder: (context, _) {
        final s = Lang.instance.s;
        final ar = Lang.instance.ar;
        return Scaffold(
          body: ScrollScope(
            controller: _scroll,
            child: Directionality(
              textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
              child: Column(
                children: [
                  NavBar(scroll: _scroll, s: s),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scroll,
                      child: Column(
                        children: [
                          HeroSection(s: s),
                          const Marquee(),
                          Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: T.wrap),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 22),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 40),
                                    Reveal(child: SectionHead(index: '01', title: s['projects']!, sub: s['projectsSub']!)),
                                    const SizedBox(height: 26),
                                    const ProjectGrid(),
                                    const SizedBox(height: 70),
                                    Reveal(child: SectionHead(index: '02', title: s['skills']!, sub: s['skillsSub']!)),
                                    const SizedBox(height: 18),
                                    const Reveal(child: Skills()),
                                    const SizedBox(height: 70),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          ContactSection(s: s),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class Reveal extends StatefulWidget {
  final Widget child;
  final int delayMs;
  final double dy;
  const Reveal({super.key, required this.child, this.delayMs = 0, this.dy = 34});

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  bool shown = false;
  ScrollController? _c;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final c = ScrollScope.of(context);
    if (c != _c) {
      _c?.removeListener(_check);
      _c = c;
      _c?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    _c?.removeListener(_check);
    super.dispose();
  }

  void _check() {
    if (shown || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final y = box.localToGlobal(Offset.zero).dy;
    final h = MediaQuery.of(context).size.height;
    if (y < h * 0.9) {
      Future.delayed(Duration(milliseconds: widget.delayMs), () {
        if (mounted) setState(() => shown = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: shown ? 1 : 0,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      child: AnimatedSlide(
        offset: shown ? Offset.zero : Offset(0, widget.dy / 100),
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

class Marquee extends StatefulWidget {
  const Marquee({super.key});

  @override
  State<Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 22))..repeat();
  static const _ar = ['مصاريفي', 'مواقيت', 'تماريني', 'مطعمي', 'مذكراتي', 'اختبار', 'طقس', 'قرطاس'];
  static const _en = ['Masroofy', 'Mawaqit', 'Tamarini', 'Matami', 'Mothakirat', 'Ikhtibar', 'Taqs', 'Qartas'];

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = Lang.instance.ar ? _ar : _en;
    const unit = 980.0;
    return Container(
      height: 54,
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: T.line), bottom: BorderSide(color: T.line)),
      ),
      child: ClipRect(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final shift = _c.value * unit;
            return Stack(
              children: [
                for (int k = 0; k < 3; k++)
                  Positioned(
                    left: k * unit - shift,
                    top: 0,
                    bottom: 0,
                    child: Row(
                      children: [
                        for (final it in items)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Row(
                              children: [
                                Container(width: 5, height: 5, decoration: const BoxDecoration(color: T.accent, shape: BoxShape.circle)),
                                const SizedBox(width: 10),
                                Text(it, style: const TextStyle(fontFamily: T.disp, fontSize: 15, fontWeight: FontWeight.w600, color: T.muted)),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class NavBar extends StatefulWidget {
  final ScrollController scroll;
  final Map<String, String> s;
  const NavBar({super.key, required this.scroll, required this.s});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  double progress = 0;

  @override
  void initState() {
    super.initState();
    widget.scroll.addListener(_onScroll);
  }

  void _onScroll() {
    final max = widget.scroll.position.maxScrollExtent;
    final v = max <= 0 ? 0.0 : (widget.scroll.offset / max).clamp(0.0, 1.0);
    if ((v - progress).abs() > 0.004) setState(() => progress = v);
  }

  @override
  void dispose() {
    widget.scroll.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: T.bg, border: Border(bottom: BorderSide(color: T.line))),
      child: Column(
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: T.wrap),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                child: Row(
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.4, end: 1),
                      duration: const Duration(milliseconds: 1400),
                      curve: Curves.easeInOut,
                      builder: (context, v, _) => Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: T.accent.withValues(alpha: 0.35 + 0.65 * v)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(widget.s['name']!, style: const TextStyle(fontFamily: T.disp, fontWeight: FontWeight.w700, fontSize: 16)),
                    const Spacer(),
                    TextButton(
                      onPressed: () => Lang.instance.toggle(),
                      child: Text(Lang.instance.ar ? 'EN' : 'ع', style: const TextStyle(color: T.accent, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 2,
            child: FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: progress < 0.002 ? 0.002 : progress,
              child: Container(color: T.accent),
            ),
          ),
        ],
      ),
    );
  }
}

class HeroSection extends StatefulWidget {
  final Map<String, String> s;
  const HeroSection({super.key, required this.s});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 13))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, outer) {
      final wide = outer.maxWidth > 820;
      final content = Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: T.wrap),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22, vertical: wide ? 0 : 30),
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 6, child: _heroText(true)),
                      const SizedBox(width: 30),
                      Expanded(flex: 5, child: Center(child: _PhoneHero(controller: _c, width: 250))),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _heroText(false),
                      const SizedBox(height: 26),
                      Center(child: _PhoneHero(controller: _c, width: 210)),
                    ],
                  ),
          ),
        ),
      );
      return Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _c,
                builder: (context, _) => CustomPaint(painter: _BlobPainter(_c.value)),
              ),
            ),
          ),
          if (wide) SizedBox(height: 660, child: content) else content,
        ],
      );
    });
  }

  Widget _heroText(bool wide) {
    final s = widget.s;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Reveal(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
            decoration: BoxDecoration(color: T.accentWash, borderRadius: BorderRadius.circular(T.r)),
            child: Text(s['role']!, style: const TextStyle(fontSize: 12, color: T.accent2, fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 20),
        Reveal(
          delayMs: 90,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s['hero1']!, style: _h(wide)),
              AnimatedBuilder(
                animation: _c,
                builder: (context, child) {
                  final v = _c.value;
                  return ShaderMask(
                    blendMode: BlendMode.srcIn,
                    shaderCallback: (r) => LinearGradient(
                      begin: Alignment(-2 + 4 * v, -0.8),
                      end: Alignment(0 + 4 * v, 0.8),
                      colors: const [T.accent2, T.accent, Color(0xFFD98A5F), T.accent, T.accent2],
                      stops: const [0.0, 0.3, 0.5, 0.7, 1.0],
                    ).createShader(r),
                    child: child,
                  );
                },
                child: Text(s['hero2']!, style: _h(wide).copyWith(color: Colors.white)),
              ),
              Text(s['hero3']!, style: _h(wide)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Reveal(
          delayMs: 180,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Text(s['lead']!, style: const TextStyle(fontSize: 15.5, height: 1.85, color: T.muted)),
          ),
        ),
        const SizedBox(height: 26),
        Reveal(
          delayMs: 260,
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _Primary(label: s['cta1']!, onTap: () {
                ScrollScope.of(context)?.animateTo(640, duration: const Duration(milliseconds: 900), curve: Curves.easeInOutCubic);
              }),
              _Ghost(label: s['cta2']!, onTap: () => _launch('https://wa.me/201040685877')),
            ],
          ),
        ),
      ],
    );
  }

  TextStyle _h(bool wide) => TextStyle(
        fontFamily: T.disp,
        fontSize: wide ? 46 : 30,
        height: 1.18,
        fontWeight: FontWeight.w700,
        color: T.ink,
        letterSpacing: -0.8,
      );
}

class _BlobPainter extends CustomPainter {
  final double t;
  _BlobPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final blobs = [
      [T.glowA, 0.0, 0.18, 0.30, 0.55],
      [T.glowB, 2.1, 0.82, 0.22, 0.45],
      [T.glowC, 4.2, 0.50, 0.75, 0.40],
    ];
    for (final b in blobs) {
      final phase = t * 2 * math.pi + (b[1] as double);
      final cx = size.width * ((b[2] as double) + 0.13 * math.sin(phase));
      final cy = size.height * ((b[3] as double) + 0.11 * math.cos(phase * 0.8));
      final r = size.shortestSide * (0.55 + 0.10 * math.sin(phase * 1.3));
      final color = b[0] as Color;
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [color.withValues(alpha: 0.85), color.withValues(alpha: 0.0)],
        ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r));
      canvas.drawCircle(Offset(cx, cy), r, paint);
    }
  }

  @override
  bool shouldRepaint(_BlobPainter old) => old.t != t;
}

class _PhoneHero extends StatelessWidget {
  final AnimationController controller;
  final double width;
  const _PhoneHero({required this.controller, this.width = 250});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final t = controller.value * 2 * math.pi;
        final dy = 16 * math.sin(t);
        final rot = 0.045 * math.sin(t * 0.7);
        return Transform.translate(
          offset: Offset(0, dy),
          child: Transform.rotate(
            angle: rot,
            child: Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(34),
                boxShadow: [BoxShadow(color: T.ink.withValues(alpha: 0.16 + 0.06 * math.sin(t)), blurRadius: 40 + 10 * math.sin(t), offset: const Offset(0, 22))],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(34),
                child: Image.asset('assets/projects/masroofy-frame.png', fit: BoxFit.contain),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Primary extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _Primary({required this.label, required this.onTap});

  @override
  State<_Primary> createState() => _PrimaryState();
}

class _PrimaryState extends State<_Primary> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          transform: Matrix4.translationValues(0, hover ? -2 : 0, 0),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: hover ? [T.accent2, T.accent] : [T.accent, T.accent2]),
            borderRadius: BorderRadius.circular(T.r),
            boxShadow: [BoxShadow(color: T.accent.withValues(alpha: hover ? 0.38 : 0.18), blurRadius: hover ? 26 : 14, offset: const Offset(0, 8))],
          ),
          child: Text(widget.label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
        ),
      ),
    );
  }
}

class _Ghost extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _Ghost({required this.label, required this.onTap});

  @override
  State<_Ghost> createState() => _GhostState();
}

class _GhostState extends State<_Ghost> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          decoration: BoxDecoration(
            color: hover ? T.surface : Colors.transparent,
            border: Border.all(color: hover ? T.ink : T.line2),
            borderRadius: BorderRadius.circular(T.r),
          ),
          child: Text(widget.label, style: const TextStyle(color: T.ink, fontWeight: FontWeight.w600, fontSize: 14)),
        ),
      ),
    );
  }
}

class SectionHead extends StatelessWidget {
  final String index;
  final String title;
  final String sub;
  const SectionHead({super.key, required this.index, required this.title, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(index, style: const TextStyle(fontFamily: T.disp, fontSize: 13, color: T.accent, fontWeight: FontWeight.w600, letterSpacing: 1.2)),
            const SizedBox(width: 10),
            Container(width: 30, height: 1, color: T.accent),
            const SizedBox(width: 12),
            Text(title, style: const TextStyle(fontFamily: T.disp, fontSize: 26, fontWeight: FontWeight.w700)),
          ],
        ),
        if (sub.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(sub, style: const TextStyle(color: T.muted, fontSize: 14)),
          ),
      ],
    );
  }
}

class ProjectGrid extends StatelessWidget {
  const ProjectGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final cols = c.maxWidth > 980 ? 3 : (c.maxWidth > 640 ? 2 : 1);
      const gap = 18.0;
      final w = (c.maxWidth - gap * (cols - 1)) / cols;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (var i = 0; i < kProjects.length; i++)
            SizedBox(width: w, child: Reveal(delayMs: 60 * (i % 3), child: ProjectCard(p: kProjects[i]))),
        ],
      );
    });
  }
}

class ProjectCard extends StatefulWidget {
  final Project p;
  const ProjectCard({super.key, required this.p});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    final s = Lang.instance.s;
    final ar = Lang.instance.ar;
    final p = widget.p;
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, hover ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: T.surface,
          border: Border.all(color: hover ? T.accent.withValues(alpha: 0.45) : T.line),
          borderRadius: BorderRadius.circular(T.rLg),
          boxShadow: [BoxShadow(color: T.ink.withValues(alpha: hover ? 0.10 : 0.04), blurRadius: hover ? 30 : 12, offset: Offset(0, hover ? 16 : 6))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 320,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: T.bg,
                border: Border(bottom: BorderSide(color: T.line)),
                borderRadius: BorderRadius.vertical(top: Radius.circular(T.rLg)),
              ),
              padding: const EdgeInsets.fromLTRB(40, 22, 40, 0),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                child: AnimatedScale(
                  scale: hover ? 1.03 : 1,
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                  alignment: Alignment.topCenter,
                  child: Image.asset('assets/projects/${p.slug}-frame.png', fit: BoxFit.cover, alignment: Alignment.topCenter),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ar ? p.ar : p.en, style: const TextStyle(fontFamily: T.disp, fontSize: 17, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(ar ? p.descAr : p.descEn, style: const TextStyle(color: T.muted, fontSize: 13, height: 1.65)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: p.stack
                        .map((t) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: T.bg, border: Border.all(color: T.line), borderRadius: BorderRadius.circular(4)),
                              child: Text(t, style: const TextStyle(fontSize: 11, color: T.muted)),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _Btn(label: s['demo']!, url: 'https://somvv3a.github.io/${p.repo}/', primary: true),
                      const SizedBox(width: 8),
                      _Btn(label: s['code']!, url: 'https://github.com/somvv3a/${p.repo}', primary: false),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Btn extends StatefulWidget {
  final String label;
  final String url;
  final bool primary;
  const _Btn({required this.label, required this.url, required this.primary});

  @override
  State<_Btn> createState() => _BtnState();
}

class _BtnState extends State<_Btn> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: () => _launch(widget.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: widget.primary ? (hover ? T.accent2 : T.accent) : (hover ? T.bg : Colors.transparent),
            border: Border.all(color: widget.primary ? T.accent : T.line2),
            borderRadius: BorderRadius.circular(T.r),
          ),
          child: Text(widget.label, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: widget.primary ? Colors.white : T.ink)),
        ),
      ),
    );
  }
}

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) {
    const items = ['Flutter', 'Dart', 'State management', 'Firebase', 'REST APIs', 'Supabase', 'APK publishing'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items
          .map((t) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                decoration: BoxDecoration(color: T.surface, border: Border.all(color: T.line), borderRadius: BorderRadius.circular(T.r)),
                child: Text(t, style: const TextStyle(fontSize: 13, color: T.ink)),
              ))
          .toList(),
    );
  }
}

class ContactSection extends StatefulWidget {
  final Map<String, String> s;
  const ContactSection({super.key, required this.s});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 18))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.s;
    return Container(
      width: double.infinity,
      color: T.dark,
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) => CustomPaint(painter: _DarkGlowPainter(_c.value)),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: T.wrap),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 76, horizontal: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Reveal(child: Text(s['contact']!, style: const TextStyle(fontFamily: T.disp, fontSize: 30, fontWeight: FontWeight.w700, color: T.onDark))),
                    const SizedBox(height: 10),
                    Reveal(delayMs: 80, child: Text(s['contactLead']!, style: const TextStyle(color: T.onDarkMuted, fontSize: 14.5, height: 1.7))),
                    const SizedBox(height: 26),
                    Reveal(
                      delayMs: 160,
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _DarkBtn(label: s['whatsapp']!, value: '+20 104 068 5877', onTap: () => _launch('https://wa.me/201040685877')),
                          _DarkBtn(label: s['email']!, value: 'ismaelmohamed0100@gmail.com', onTap: () => _launch('mailto:ismaelmohamed0100@gmail.com')),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    const Divider(color: T.lineDark, height: 1),
                    const SizedBox(height: 16),
                    Text(s['footer']!, style: const TextStyle(color: T.onDarkMuted, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkBtn extends StatefulWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  const _DarkBtn({required this.label, required this.value, required this.onTap});

  @override
  State<_DarkBtn> createState() => _DarkBtnState();
}

class _DarkBtnState extends State<_DarkBtn> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: hover ? T.dark2 : Colors.transparent,
            border: Border.all(color: hover ? T.accentOnDark : T.lineDark),
            borderRadius: BorderRadius.circular(T.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.label, style: const TextStyle(color: T.accentOnDark, fontSize: 11.5, fontWeight: FontWeight.w600)),
              const SizedBox(height: 3),
              Text(widget.value, style: const TextStyle(color: T.onDark, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}

class _DarkGlowPainter extends CustomPainter {
  final double t;
  _DarkGlowPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final phase = t * 2 * math.pi;
    final cx = size.width * (0.75 + 0.08 * math.sin(phase));
    final cy = size.height * (0.3 + 0.1 * math.cos(phase));
    final r = size.shortestSide * 0.9;
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [T.accent.withValues(alpha: 0.30), T.accent.withValues(alpha: 0.0)],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r));
    canvas.drawCircle(Offset(cx, cy), r, paint);
  }

  @override
  bool shouldRepaint(_DarkGlowPainter old) => old.t != t;
}

Future<void> _launch(String url) async {
  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    await launchUrl(uri);
  }
}
