import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const V = [
  ['بوس', 'دلّك', 'مسّد', 'اطبع بوسة على'],
  ['بوس بشغف', 'داعب', 'عضّ بخفة', 'اهمس وإنت قريب من', 'نفّخ بهدوء على', 'دلّك بزيت'],
  ['داعب', 'بوس بجرأة', 'عضّ برقة', 'حط تلجة على', 'دلّك بزيت دافي', 'اضغط بخفة على'],
];
const A = [
  ['إيد', 'كتف', 'رقبة', 'ضهر', 'وش', 'جبهة', 'ودن', 'وسط'],
  ['رقبة', 'بطن', 'فخد', 'ضهر', 'كتف', 'شفايف', 'وسط', 'ودن'],
  ['رقبة', 'صدر', 'بطن', 'فخد', 'ضهر', 'سُرّة', 'داخل فخد', 'كتف'],
];
const T = [
  ['لمدة دقيقة', 'لمدة دقيقتين', 'ببطء وبعيون مقفولة', 'من غير كلام'],
  ['لمدة دقيقتين', 'لمدة ٣ دقايق', 'وإنت بتبص في عينيه', 'ببطء من غير استعجال', 'وهو معصوب العينين'],
  ['لمدة دقيقتين وإنت اللي متحكم', 'لمدة ٣ دقايق و{b} ممنوع يتحرك', 'وهو معصوب العينين', 'لحد ما يقولك كفاية', 'ببطء شديد'],
];
const SS = [
  ['احكيلي عن', 'إيه رأيك في', 'إيه أحلى حاجة في', 'فكّرني بتفاصيل', 'إيه اللي بتحبه في'],
  ['احكيلي بصراحة عن', 'إيه أكتر حاجة بتهيّجك في', 'إيه رأيك الصريح في', 'اوصفلي حلمك عن', 'إيه أجرأ فكرة جت في بالك عن'],
  ['احكيلي بدون خجل عن', 'إيه أكتر حاجة بتجنّنك في', 'اعترفلي بأجرأ فانتازيا عن', 'قولي بالتفصيل إيه نفسك نعمله في', 'إيه الحدود اللي نفسك نكسرها في'],
];
const TP = [
  ['أول بوسة بينا', 'أول مرة شفتني', 'ريحتي', 'ضحكتي', 'لمستي', 'أحلى ليلة قضيناها', 'الهدوم اللي بحبها عليا', 'صوتي لما بهمس', 'أول موعد بينا', 'الحضن بتاعنا'],
  ['رقبتي', 'اللمس بعيون مقفولة', 'ليلة في فندق', 'الدش مع بعض', 'التدليك بالزيت', 'اللبس الجريء', 'الهمس وسط الناس', 'الرسايل الساخنة', 'الغيرة', 'الرقص'],
  ['الأماكن الغريبة', 'لعب الأدوار', 'العصابة على العين', 'الأوامر والتحكم', 'الهمس بكلام جريء', 'الصوت العالي', 'الجنس الصبح', 'الجنس بعد خناقة', 'السيطرة الكاملة', 'التجريب الجديد'],
];
const W = [
  'كارت مفاجأة: بدّلوا الأدوار في التحدي الجاي.',
  'كارت مفاجأة: {a} يختار تحدي لـ{b} ويكون هو المتحكم.',
  'كارت مفاجأة: بوسة طويلة من غير كلام لحد ما حد يضحك.',
  'كارت مفاجأة: كل واحد يقول للتاني حاجة بيحبها فيه ويلمس مكانها.',
  'كارت مفاجأة: غمّوا عيونكم واحضنوا بعض دقيقة كاملة.',
  'كارت مفاجأة: {b} يهمس لـ{a} بأكتر حاجة نفسه فيها الليلة.',
  'كارت مفاجأة: اطفوا الأنوار وكملوا الجولة الجاية بالهمس بس.',
  'كارت مفاجأة: {a} يرقص لـ{b} رقصة بطيئة وإنت تختار الأغنية.',
];

Map<String, List<String>> _build(int l) {
  final d = <String>[], q = <String>[];
  for (final v in V[l]) {
    for (final a in A[l]) {
      for (final t in T[l]) {
        d.add('$v $a {b} $t.');
      }
    }
  }
  for (final s in SS[l]) {
    for (final t in TP[l]) {
      q.add('$s $t${s.startsWith('إيه') ? '؟' : '.'}');
    }
  }
  final r = Random(l * 97 + 13);
  d.shuffle(r);
  q.shuffle(r);
  return {'ت': d.take(70).toList(), 'س': q.take(30).toList()};
}

final Map<int, Map<String, List<String>>> dk = {for (var l = 0; l < 3; l++) l: _build(l)};

const bg = Color(0xFF0B0508), wine = Color(0xFF7A0F2B), rose = Color(0xFFE11D48);
const gold = Color(0xFFF0B95A), cream = Color(0xFFF7EBE3), ink = Color(0xFF2A0713), mute = Color(0xFFB99AA3);

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'ليلتنا',
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar'),
        builder: (c, w) => Directionality(textDirection: TextDirection.rtl, child: w!),
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: bg,
          colorScheme: const ColorScheme.dark(primary: rose, secondary: gold),
          useMaterial3: true,
          fontFamily: 'Cairo',
        ),
        home: const Root(),
      );
}

class Root extends StatefulWidget {
  const Root({super.key});
  @override
  State<Root> createState() => _S();
}

class _S extends State<Root> {
  bool sp = true, choose = false, wild = false, pick = false, timing = false;
  int scr = 0, lvl = 3, cur = 0, n = 0, dn = 0, sk = 0, secs = 0;
  final c1 = TextEditingController(), c2 = TextEditingController();
  List<String> P = ['أنا', 'شريكي'], fav = [];
  List<int> sc = [0, 0];
  String txt = '', tag = '', dice = 'اضغط لفّ النرد';
  Timer? tm;
  final rnd = Random();
  final stk = <String, List<String>>{};

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2800), () {
      if (mounted) setState(() => sp = false);
    });
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => fav = p.getStringList('lf') ?? []);
    });
  }

  @override
  void dispose() {
    tm?.cancel();
    super.dispose();
  }

  int get lv => lvl < 3 ? lvl : min(2, n ~/ 8);
  bool get hasTimer => !wild && tag == 'تحدي' && RegExp('دقيق|دقايق').hasMatch(txt);
  void go(int s) {
    tm?.cancel();
    setState(() {
      scr = s;
      timing = false;
    });
  }

  void start() {
    P = [c1.text.trim().isEmpty ? 'أنا' : c1.text.trim(), c2.text.trim().isEmpty ? 'شريكي' : c2.text.trim()];
    cur = 0;
    n = 0;
    dn = 0;
    sk = 0;
    sc = [0, 0];
    stk.clear();
    go(2);
    next();
  }

  void next() {
    if (choose) {
      setState(() {
        pick = true;
        wild = false;
        tag = '';
        txt = '${P[cur]}، اختار: سؤال ولا تحدي؟';
      });
    } else {
      draw();
    }
  }

  String _pop(int l, String t) {
    final k = '$l$t';
    var st = stk[k];
    if (st == null || st.isEmpty) {
      st = List<String>.of(dk[l]![t]!)..shuffle(rnd);
      stk[k] = st;
    }
    return st.removeLast();
  }

  void draw([String? t]) {
    tm?.cancel();
    n++;
    String s;
    wild = n % 7 == 0;
    if (wild) {
      s = W[rnd.nextInt(W.length)];
      tag = 'مفاجأة';
    } else {
      final k = t ?? (rnd.nextDouble() < .3 ? 'س' : 'ت');
      s = _pop(lv, k);
      tag = k == 'س' ? 'سؤال' : 'تحدي';
    }
    HapticFeedback.lightImpact();
    setState(() {
      pick = false;
      timing = false;
      txt = s.replaceAll('{a}', P[cur]).replaceAll('{b}', P[1 - cur]);
    });
  }

  void done() {
    sc[cur]++;
    dn++;
    cur = 1 - cur;
    next();
  }

  void skip() {
    sk++;
    cur = 1 - cur;
    next();
  }

  Future<void> save() async {
    if (txt.isEmpty || fav.contains(txt)) return;
    setState(() => fav = [...fav, txt]);
    final p = await SharedPreferences.getInstance();
    await p.setStringList('lf', fav);
  }

  void startTimer() {
    secs = txt.contains('٥ دقايق') ? 300 : txt.contains('٣ دقايق') ? 180 : txt.contains('دقيقتين') ? 120 : 60;
    timing = true;
    tm?.cancel();
    tm = Timer.periodic(const Duration(seconds: 1), (x) {
      if (secs <= 1) {
        x.cancel();
        secs = 0;
        HapticFeedback.heavyImpact();
      } else {
        secs--;
      }
      setState(() {});
    });
    setState(() {});
  }

  void roll() {
    final l = lv, b = P[1 - cur];
    String r(List<String> x) => x[rnd.nextInt(x.length)];
    setState(() => dice = '${r(V[l])} ${r(A[l])} $b ${r(T[l]).replaceAll('{b}', b)}.');
  }

  Widget btn(String t, VoidCallback f, {bool main = false, bool sel = false}) => Padding(
        padding: const EdgeInsets.all(4),
        child: FilledButton(
          onPressed: f,
          style: FilledButton.styleFrom(
            backgroundColor: main ? rose : (sel ? const Color(0x33F0B95A) : const Color(0x14FFFFFF)),
            foregroundColor: Colors.white,
            minimumSize: const Size(0, 52),
            side: BorderSide(color: sel ? gold : (main ? rose : const Color(0xFF4A1A2A)), width: 1.5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: Text(t, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, fontVariations: [FontVariation('wght', 800)])),
        ),
      );

  Widget h(String t) => Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 6),
        child: Text(t, style: const TextStyle(fontSize: 30, fontFamily: 'Lalezar', color: gold)),
      );

  Widget card(String tg, String t, {bool w = false, Widget? extra}) => Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 300),
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: w ? null : cream,
          gradient: w ? const LinearGradient(colors: [ink, wine], begin: Alignment.topRight, end: Alignment.bottomLeft) : null,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: w ? gold : wine, width: 3),
          boxShadow: const [BoxShadow(color: Color(0x66E11D48), blurRadius: 40)],
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (tg.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
              decoration: BoxDecoration(color: w ? gold : rose, borderRadius: BorderRadius.circular(99)),
              child: Text(tg, style: TextStyle(color: w ? ink : Colors.white, fontWeight: FontWeight.w800)),
            ),
          const SizedBox(height: 16),
          Text(t, style: TextStyle(fontSize: 27, height: 1.6, fontFamily: 'Lalezar', color: w ? gold : ink)),
          if (extra != null) extra,
        ]),
      );

  Widget body() {
    switch (scr) {
      case 0:
        return Column(children: [
          Image.asset('assets/images/logo.png', width: 120),
          const Text('ليلتنا', style: TextStyle(fontSize: 64, fontFamily: 'Lalezar', color: gold)),
          const Text('لعبة كروت لشخصين بالغين. ٣٠٠ كارت من الدافي للنار.', style: TextStyle(color: mute)),
          const SizedBox(height: 10),
          const Text('القواعد: أي حد يقول "فاصل" في أي وقت والكل يقف فوراً. التخطي مسموح من غير أسئلة. كل حاجة بالتراضي والاحترام.', style: TextStyle(color: mute, height: 1.7)),
          const SizedBox(height: 14),
          SizedBox(width: double.infinity, child: btn('أنا وشريكي فوق 18 وموافقين', () => go(1), main: true)),
        ]);
      case 1:
        const names = [['دافي', 'همسات وبوسات ومساج'], ['سخن', 'لمس وخيالات مثيرة'], ['نار', 'جريء جداً'], ['متدرج', 'يسخن مع الوقت']];
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          h('مين بيلعب؟'),
          TextField(controller: c1, maxLength: 20, decoration: const InputDecoration(hintText: 'اسمك', counterText: '', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          TextField(controller: c2, maxLength: 20, decoration: const InputDecoration(hintText: 'اسم شريكك', counterText: '', border: OutlineInputBorder())),
          h('مستوى الجرأة'),
          for (var i = 0; i < 4; i++)
            SizedBox(width: double.infinity, child: btn('${names[i][0]} · ${names[i][1]}', () => setState(() => lvl = i), sel: lvl == i)),
          SwitchListTile(value: choose, onChanged: (v) => setState(() => choose = v), title: const Text('الواحد يختار: سؤال ولا تحدي')),
          SizedBox(width: double.infinity, child: btn('يلا نولّع', start, main: true)),
        ]);
      case 2:
        return Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('الدور على ${P[cur]}', style: const TextStyle(fontSize: 24, fontFamily: 'Lalezar', color: gold)),
            Text('كارت ${pick ? n + 1 : n} · ${['دافي', 'سخن', 'نار'][lv]}', style: const TextStyle(color: mute)),
          ]),
          card(tag, txt,
              w: wild,
              extra: (!pick && hasTimer)
                  ? Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: timing
                          ? Text(secs == 0 ? 'خلص الوقت' : '${secs ~/ 60}:${(secs % 60).toString().padLeft(2, '0')}', style: const TextStyle(fontSize: 42, fontFamily: 'Lalezar', color: rose))
                          : OutlinedButton(onPressed: startTimer, child: const Text('ابدأ المؤقت')))
                  : null),
          if (pick)
            Row(children: [Expanded(child: btn('سؤال', () => draw('س'), main: true)), Expanded(child: btn('تحدي', () => draw('ت'), main: true))])
          else
            Row(children: [
              Expanded(child: btn('اتنفذ +١', done, main: true)),
              Expanded(child: btn('تخطي', skip)),
              Expanded(child: btn(fav.contains(txt) ? '✓' : '♥', save)),
            ]),
        ]);
      case 3:
        return Column(children: [
          h('فاصل'),
          const Text('خدوا راحتكم. مفيش أي ضغط. اتكلموا لو حابين، وكملوا لما تبقوا جاهزين.', style: TextStyle(color: mute)),
          SizedBox(width: double.infinity, child: btn('نكمل', () => go(2), main: true)),
        ]);
      case 4:
        return Column(children: [
          h('النرد'),
          card('نرد', dice),
          SizedBox(width: double.infinity, child: btn('لفّ النرد', roll, main: true)),
        ]);
      case 5:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          h('المفضلة'),
          if (fav.isEmpty) const Text('لسه مفيش كروت. اضغط ♥ على أي كارت يعجبك.', style: TextStyle(color: mute)),
          for (final f in fav) Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 12), decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFF4A1A2A)))), child: Text(f)),
        ]);
      default:
        Widget box(String nm, int v) => Expanded(
            child: Container(
                margin: const EdgeInsets.all(6),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(border: Border.all(color: const Color(0xFF4A1A2A), width: 1.5), borderRadius: BorderRadius.circular(18)),
                child: Column(children: [Text(nm), Text('$v', style: const TextStyle(fontSize: 64, fontFamily: 'Lalezar', color: gold))])));
        return Column(children: [
          h('النتيجة'),
          Row(children: [box(P[0], sc[0]), box(P[1], sc[1])]),
          Text('كروت اتلعبت: $n · اتنفذ: $dn · اتخطى: $sk', style: const TextStyle(color: mute)),
          SizedBox(width: double.infinity, child: btn('جلسة جديدة', () => go(1), main: true)),
        ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (sp) {
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(gradient: RadialGradient(colors: [wine, bg], radius: .9, center: Alignment(0, -.2))),
          child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
            Image.asset('assets/images/logo.png', width: 170),
            const Text('ليلتنا', style: TextStyle(fontSize: 84, fontFamily: 'Lalezar', color: gold)),
            const Text('لعبة الأزواج', style: TextStyle(color: mute)),
          ])),
        ),
      );
    }
    const tabs = [2, 4, 5, 6];
    final nav = tabs.contains(scr);
    return Scaffold(
      appBar: nav
          ? AppBar(
              backgroundColor: bg,
              title: Image.asset('assets/images/logo.png', height: 34),
              actions: [TextButton(onPressed: () => go(3), child: const Text('فاصل', style: TextStyle(color: gold, fontWeight: FontWeight.w800)))],
            )
          : null,
      bottomNavigationBar: nav
          ? BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              backgroundColor: bg,
              selectedItemColor: gold,
              unselectedItemColor: mute,
              currentIndex: tabs.indexOf(scr),
              onTap: (i) => go(tabs[i]),
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.style), label: 'الكروت'),
                BottomNavigationBarItem(icon: Icon(Icons.casino), label: 'النرد'),
                BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'المفضلة'),
                BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'النتيجة'),
              ],
            )
          : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: SingleChildScrollView(padding: const EdgeInsets.all(18), child: body()),
          ),
        ),
      ),
    );
  }
}
