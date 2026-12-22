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
      'تتبّع مصروفات شهرية: ميزانية، فئات، تقارير، وحفظ محلي.',
      'Monthly expense tracking with budget, categories, reports and local storage.',
      ['Flutter', 'Dart', 'shared_preferences']),
  Project('prayer', 'mawaqit', 'مواقيت', 'Mawaqit',
      'مواقيت الصلاة لمدن مصر من Aladhan API مع عدّاد تنازلي والتاريخ الهجري.',
      'Prayer times for Egyptian cities from the Aladhan API, live countdown and Hijri date.',
      ['Flutter', 'REST API', 'http']),
  Project('workout', 'tamarini', 'تمريني', 'Tamarini',
      'خطط تمرين وجلسة مباشرة بمؤقّت راحة وتتبّع المجموعات.',
      'Workout plans with a live session, rest timer and set tracking.',
      ['Flutter', 'Dart', 'Timer']),
  Project('food', 'matami', 'مطعم النخيل', 'Palm Restaurant',
      'قائمة طعام بفئات، تفاصيل صنف، وسلة بكميات وإجمالي.',
      'Menu with categories, item detail with sizes, and a cart with quantities and totals.',
      ['Flutter', 'State management']),
  Project('notes', 'mothakirat', 'مذكراتي', 'Notes',
      'ملاحظات سريعة مع بحث، تصنيفات، وتثبيت، وحفظ محلي.',
      'Quick notes with search, tags, pinning and local storage.',
      ['Flutter', 'shared_preferences']),
  Project('quiz', 'ikhtibar', 'اختبار', 'Quiz',
      'كويز عربي بثلاث مواضيع، مؤقّت لكل سؤال، ونتيجة ومراجعة.',
      'Arabic quiz with three topics, per-question timer, score and review.',
      ['Flutter', 'Dart', 'Timer']),
  Project('weather', 'taqs', 'طقس', 'Weather',
      'حالة الجو وتوقعات ستة أيام من Open-Meteo مع بحث المدن.',
      'Current conditions and a six-day forecast from Open-Meteo, with city search.',
      ['Flutter', 'REST API', 'http']),
  Project('qr', 'qartas', 'قرطاس', 'Qartas',
      'مولّد رموز QR بألوان وأنواع وسجل محفوظ.',
      'QR generator with colour presets, kinds and saved history.',
      ['Flutter', 'qr_flutter']),
];

const Map<String, Map<String, String>> kStrings = {
  'ar': {
    'name': 'إسماعيل محمد',
    'role': 'مطوّر تطبيقات فلاتر',
    'hero': 'أبني تطبيقات موبايل عربية، سريعة ومرتّبة.',
    'lead': 'ثمانية تطبيقات فلاتر حقيقية، كل واحد منها شغّال دلوقتي: تقدر تفتح الديمو وتجرّبه من المتصفح، وتشوف الكود على جيت هاب.',
    'cta1': 'شوف المشاريع',
    'cta2': 'تواصل معايا',
    'projects': 'المشاريع',
    'projectsSub': 'كل تطبيق هنا مبني بالكامل: واجهة، حالة، وتخزين أو API.',
    'demo': 'الديمو',
    'code': 'الكود',
    'skills': 'المهارات',
    'contact': 'تواصل',
    'contactLead': 'متاح لشغل فلاتر: تطبيق جديد، شاشات، أو تحسين تطبيق موجود.',
    'whatsapp': 'واتساب',
    'email': 'الإيميل',
    'footer': 'إسماعيل محمد · تطبيقات فلاتر',
  },
  'en': {
    'name': 'Ismail Mohamed',
    'role': 'Flutter developer',
    'hero': 'I build fast, tidy Arabic mobile apps.',
    'lead': 'Eight real Flutter apps, each one running today: open the demo and try it in the browser, then read the code on GitHub.',
    'cta1': 'See the work',
    'cta2': 'Get in touch',
    'projects': 'Projects',
    'projectsSub': 'Every app here is built end to end: UI, state, and storage or an API.',
    'demo': 'Live demo',
    'code': 'Code',
    'skills': 'Skills',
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

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ismail Mohamed · Flutter',
      debugShowCheckedModeBanner: false,
      theme: siteTheme(),
      home: const Directionality(textDirection: TextDirection.rtl, child: HomePage()),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Lang.instance,
      builder: (context, _) {
        final s = Lang.instance.s;
        final ar = Lang.instance.ar;
        return Scaffold(
          body: Directionality(
            textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const NavBar(),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: T.wrap),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 54),
                          HeroBlock(s: s),
                          const SizedBox(height: 60),
                          SectionHead(title: s['projects']!, sub: s['projectsSub']!),
                          const SizedBox(height: 22),
                          const ProjectGrid(),
                          const SizedBox(height: 64),
                          SectionHead(title: s['skills']!, sub: ''),
                          const SizedBox(height: 16),
                          const Skills(),
                          const SizedBox(height: 64),
                        ],
                      ),
                    ),
                  ),
                  ContactSection(s: s),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Lang.instance.s;
    return Container(
      decoration: const BoxDecoration(
        color: T.bg,
        border: Border(bottom: BorderSide(color: T.line)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: T.wrap),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            child: Row(
              children: [
                Container(width: 10, height: 10, decoration: const BoxDecoration(color: T.accent, shape: BoxShape.circle)),
                const SizedBox(width: 10),
                Text(s['name']!, style: const TextStyle(fontFamily: T.disp, fontWeight: FontWeight.w700, fontSize: 16)),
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
    );
  }
}

class HeroBlock extends StatelessWidget {
  final Map<String, String> s;
  const HeroBlock({super.key, required this.s});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth > 760;
      final text = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: T.accentWash, borderRadius: BorderRadius.circular(T.r)),
            child: Text(s['role']!, style: const TextStyle(fontSize: 12, color: T.accent2, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(height: 18),
          Text(s['hero']!, style: TextStyle(fontFamily: T.disp, fontSize: wide ? 48 : 28, height: 1.12, fontWeight: FontWeight.w700, color: T.ink, letterSpacing: -0.8)),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(s['lead']!, style: const TextStyle(fontSize: 15.5, height: 1.8, color: T.muted)),
          ),
          const SizedBox(height: 26),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _Primary(label: s['cta1']!, onTap: () => _launch('https://somvv3a.github.io/flutter-portfolio/#work')),
              _Ghost(label: s['cta2']!, onTap: () => _launch('https://wa.me/201040685877')),
            ],
          ),
        ],
      );
      final stats = Column(
        children: [
          _stat('8', Lang.instance.ar ? 'تطبيقات مكتملة' : 'shipped apps'),
          const SizedBox(height: 10),
          _stat('Flutter 3', Lang.instance.ar ? 'أحدث إصدار' : 'latest release'),
          const SizedBox(height: 10),
          _stat('AR / EN', Lang.instance.ar ? 'واجهات عربية أولاً' : 'Arabic-first UI'),
        ],
      );
      if (!wide) {
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [text, const SizedBox(height: 26), Row(children: [Expanded(child: stats)])]);
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: text),
          const SizedBox(width: 40),
          SizedBox(width: 260, child: stats),
        ],
      );
    });
  }

  Widget _stat(String big, String small) => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: T.surface, border: Border.all(color: T.line), borderRadius: BorderRadius.circular(T.r)),
        child: Row(
          children: [
            Text(big, style: const TextStyle(fontFamily: T.disp, fontWeight: FontWeight.w700, fontSize: 18)),
            const SizedBox(width: 10),
            Expanded(child: Text(small, style: const TextStyle(color: T.muted, fontSize: 12.5))),
          ],
        ),
      );
}

class _Primary extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _Primary({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(color: T.accent, borderRadius: BorderRadius.circular(T.r)),
        child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
      ),
    );
  }
}

class _Ghost extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _Ghost({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(border: Border.all(color: T.line2), borderRadius: BorderRadius.circular(T.r)),
        child: Text(label, style: const TextStyle(color: T.ink, fontWeight: FontWeight.w600, fontSize: 14)),
      ),
    );
  }
}

class SectionHead extends StatelessWidget {
  final String title;
  final String sub;
  const SectionHead({super.key, required this.title, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 26, height: 2, color: T.accent),
            const SizedBox(width: 10),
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
      final gap = 18.0;
      final w = (c.maxWidth - gap * (cols - 1)) / cols;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: kProjects.map((p) => SizedBox(width: w, child: ProjectCard(p: p))).toList(),
      );
    });
  }
}

class ProjectCard extends StatelessWidget {
  final Project p;
  const ProjectCard({super.key, required this.p});

  @override
  Widget build(BuildContext context) {
    final s = Lang.instance.s;
    final ar = Lang.instance.ar;
    return Container(
      decoration: BoxDecoration(color: T.surface, border: Border.all(color: T.line), borderRadius: BorderRadius.circular(T.rLg)),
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
              child: Image.asset('assets/projects/${p.slug}-frame.png', fit: BoxFit.cover, alignment: Alignment.topCenter),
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
                    _cardBtn(s['demo']!, 'https://somvv3a.github.io/${p.repo}/', true),
                    const SizedBox(width: 8),
                    _cardBtn(s['code']!, 'https://github.com/somvv3a/${p.repo}', false),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardBtn(String label, String url, bool primary) {
    return GestureDetector(
      onTap: () => _launch(url),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: primary ? T.accent : Colors.transparent,
          border: Border.all(color: primary ? T.accent : T.line2),
          borderRadius: BorderRadius.circular(T.r),
        ),
        child: Text(label, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: primary ? Colors.white : T.ink)),
      ),
    );
  }
}

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) {
    const items = ['Flutter', 'Dart', 'State management', 'Firebase', 'REST APIs', 'APK publishing'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items
          .map((t) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: T.surface, border: Border.all(color: T.line), borderRadius: BorderRadius.circular(T.r)),
                child: Text(t, style: const TextStyle(fontSize: 13, color: T.ink)),
              ))
          .toList(),
    );
  }
}

class ContactSection extends StatelessWidget {
  final Map<String, String> s;
  const ContactSection({super.key, required this.s});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: T.dark,
      padding: const EdgeInsets.symmetric(vertical: 64, horizontal: 22),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: T.wrap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s['contact']!, style: const TextStyle(fontFamily: T.disp, fontSize: 26, fontWeight: FontWeight.w700, color: T.onDark)),
              const SizedBox(height: 10),
              Text(s['contactLead']!, style: const TextStyle(color: T.onDarkMuted, fontSize: 14.5)),
              const SizedBox(height: 22),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _darkBtn(s['whatsapp']!, '+20 104 068 5877', () => _launch('https://wa.me/201040685877')),
                  _darkBtn(s['email']!, 'ismaelmohamed0100@gmail.com', () => _launch('mailto:ismaelmohamed0100@gmail.com')),
                ],
              ),
              const SizedBox(height: 34),
              const Divider(color: T.lineDark, height: 1),
              const SizedBox(height: 16),
              Text(s['footer']!, style: const TextStyle(color: T.onDarkMuted, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _darkBtn(String label, String value, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(border: Border.all(color: T.lineDark), borderRadius: BorderRadius.circular(T.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: T.accentOnDark, fontSize: 11.5, fontWeight: FontWeight.w600)),
            const SizedBox(height: 3),
            Text(value, style: const TextStyle(color: T.onDark, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

Future<void> _launch(String url) async {
  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    await launchUrl(uri);
  }
}
