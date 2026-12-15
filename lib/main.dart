import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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

final DV = [
  ...V,
  ['بوس', 'دلّك', 'مسّد على', 'اطبع بوسة على'],
  ['بوس بجرأة', 'عضّ', 'داعب بلسانك', 'دلّك بزيت ساخن', 'اضغط بقوة على', 'اتحكم في'],
  ['ابعت لـ{b} رسالة صوتية بتوصف فيها', 'اكتب لـ{b} رسالة جريئة بتوصف فيها', 'قول لـ{b} في مكالمة الفيديو', 'اهمس لـ{b} في التليفون عن'],
  ['بوس', 'دلّك بزيت', 'داعب', 'مسّد على', 'عضّ بخفة'],
  ['بوس', 'مسّد على', 'اطبع بوسة على', 'دلّك'],
];
final DA = [
  ...A,
  ['إيد', 'وش', 'كتف', 'شعر', 'جبهة', 'خد'],
  ['رقبة', 'صدر', 'بطن', 'فخد', 'ضهر', 'داخل فخد', 'سُرّة', 'كتف'],
  ['أكتر لمسة بتوحشك', 'أول بوسة هتديها له لما تتقابلوا', 'الليلة اللي نفسك تقضيها معاه', 'اللبس اللي هتلبسه له', 'أكتر حاجة وحشاك فيه', 'أجرأ حاجة جت في بالك عنه'],
  ['رقبة', 'كتف', 'ضهر', 'إيد', 'فخد', 'وسط'],
  ['إيد', 'جبهة', 'كتف', 'خد', 'راس', 'ضهر'],
];
final DT = [
  ...T,
  ['لمدة دقيقة وإنت بتبص في عينيه', 'وقول له أحلى كلمة في قلبك', 'من غير كلام وبحب', 'وإنتوا بتسمعوا أغنية بتحبوها', 'وإنت بتحكيله ذكرى حلوة'],
  ['لحد ما يترجّاك تكمل', 'وإنت اللي بتأمر وهو بس بينفّذ', 'وهو معصوب العينين ومش عارف الجاي', 'ببطء يجنّن', 'لمدة ٣ دقايق من غير كلام'],
  ['بصوت واطي', 'من غير ما تتكسف', 'وإنت بتبص في الكاميرا', 'في أقل من دقيقة'],
  ['وإنتوا على البلكونة', 'وإنتوا تحت الغطا', 'قدام البحر', 'على ضوء الشموع', 'ببطء ومن غير استعجال', 'لمدة دقيقتين'],
  ['وقول له سامحني', 'وقول له وحشتني', 'وإنت بتبص في عينيه', 'لمدة دقيقتين من غير ما تتكلموا', 'وقول له أنا بحبك أكتر من أي خناقة', 'وإنتوا بتضحكوا'],
];
final DS = [
  ...SS,
  ['احكيلي عن', 'إيه أحلى حاجة في', 'فكّرني بتفاصيل', 'إيه اللي بيفكّرك بيّا في', 'إيه أجمل ذكرى عن'],
  ['احكيلي بدون أي خجل عن', 'اعترفلي بأجرأ رغبة عن', 'إيه أكتر حاجة بتخليك تفقد السيطرة في', 'قولي بالتفصيل أجرأ حاجة نفسك فيها عن', 'إيه الحاجة اللي بتتخيلها وبتتكسف تقولها عن'],
  ['احكيلي عن', 'إيه أكتر حاجة وحشاك في', 'إيه اللي بتعمله لما بتفتقد', 'فكّرني بتفاصيل', 'إيه أحلى حاجة في'],
  ['احكيلي عن', 'إيه أحلى حاجة في', 'إيه رأيك في', 'تخيّل معايا', 'إيه اللي نفسك نعمله في'],
  ['احكيلي إيه اللي ضايقك في', 'إيه اللي كنت محتاجه مني في', 'إيه رأيك الصريح في', 'إيه أكتر حاجة بتحبها فيا رغم', 'فكّرني بتفاصيل'],
];
final DP = [
  ...TP,
  ['أول مرة اتقابلنا', 'أول كلمة حب', 'أول هدية', 'أحلى سفرية', 'بيتنا في المستقبل', 'كلمة بحبك', 'أول مرة غيرت', 'حاجة صغيرة عملتها وفرحتك', 'أغنيتنا', 'أحلى مفاجأة'],
  ['لعب الأدوار', 'الأوامر والطاعة', 'الأماكن الممنوعة', 'الصوت العالي', 'الكلام الجريء', 'المفاجآت في نص الليل', 'الإيدين المربوطة', 'السيطرة الكاملة', 'الجنس في مكان غريب', 'الليلة اللي من غير حدود'],
  ['صوتي', 'رسايلنا', 'مكالمات الفيديو', 'أول مرة اتقابلنا', 'اللحظة اللي هنتقابل فيها', 'الأيام اللي فاتت', 'ضحكتي', 'حضني', 'ريحتي', 'أول بوسة'],
  ['أول صباح مع بعض', 'بيت جديد', 'ليلة الدخلة', 'سفرية أحلام', 'العشا على الشاطئ', 'الغطس سوا', 'الصبح في السرير', 'الفندق الفخم', 'الهدايا السرية', 'الصور التذكارية'],
  ['خناقة امبارح', 'طريقتي وقت الغضب', 'صمتي', 'كلامي الجارح', 'الغيرة', 'الاعتذار', 'اللحظة اللي غلطت فيها', 'كلامي', 'نظرتي ليك', 'بداية صلحنا'],
];

const NM = ['دافي', 'سخن', 'نار', 'رومانسي', 'نار جداً', 'عن بعد', 'شهر العسل', 'بعد الخناقة'];
const EM = [
  FontAwesomeIcons.mugHot,
  FontAwesomeIcons.fire,
  FontAwesomeIcons.volcano,
  FontAwesomeIcons.heart,
  FontAwesomeIcons.meteor,
  FontAwesomeIcons.mobileScreen,
  FontAwesomeIcons.umbrellaBeach,
  FontAwesomeIcons.dove,
];
const DESC = ['همسات وبوسات ومساج', 'لمس وخيالات مثيرة', 'جريء جداً', 'حب وكلام حلو وحضن', 'من غير حدود', 'للأزواج البعاد', 'ليالي الشهر الأول', 'صلح وحنية بعد الزعل'];
const ORDER = [3, 0, 1, 2, 4];
const DIS = ['ليلتنا (الأصلي)', 'الحاسبة', 'الملاحظات', 'الطقس'];
const DISI = [FontAwesomeIcons.heart, FontAwesomeIcons.calculator, FontAwesomeIcons.noteSticky, FontAwesomeIcons.cloudSun];
const SL = ['مفاجأة!', 'القدر قرّر:', 'كارت نادر:', 'الحظ بيقول:', 'حظك النهاردة:'];
const SA = [
  'بدّلوا الأدوار في الكارت الجاي.',
  '{a} يختار تحدي لـ{b} ويتحكم فيه.',
  'بوسة طويلة من غير كلام لحد ما حد يضحك.',
  'كل واحد يقول للتاني حاجة بيحبها فيه ويلمس مكانها.',
  'غمّوا عيونكم واحضنوا بعض دقيقة كاملة.',
  '{b} يهمس لـ{a} بأكتر حاجة نفسه فيها الليلة.',
  'اطفوا الأنوار وكملوا الجولة الجاية بالهمس بس.',
  '{a} يرقص لـ{b} رقصة بطيئة و{b} يختار الأغنية.',
];
const CH = <List<Object>>[
  [3, 'العشا', 'الليلة بدأت بشمعتين على الترابيزة. {a} و{b} قاعدين قدام بعض، والموسيقى هادية، والعيون بتتكلم أكتر من الكلام.'],
  [3, 'الحكايات', 'الكلام بقى أخف، والذكريات بدأت تطلع واحدة ورا التانية. ضحكة هنا، ونظرة طويلة هناك.'],
  [0, 'الرقصة', '{a} قام ومد إيده لـ{b}. رقصة بطيئة، والدنيا كلها وقفت حواليكم.'],
  [1, 'الغرفة', 'الأنوار اتخفضت، والمسافة بينكم بقت أقل من أي وقت. الهدوء بقى له صوت.'],
  [2, 'الشرارة', 'أول لمسة جريئة، وكل حاجة اتغيّرت. الحرارة بتزيد، ومحدش عايز يوقف.'],
  [2, 'النار', 'الليل بقى ليكم لوحدكم. كل لمسة بتسأل وكل نظرة بتجاوب.'],
  [4, 'الذروة', 'من غير حدود وبكل ثقة، الليلة وصلت لأعلى نقطة ليها.'],
  [3, 'الصبح', 'الشمس بدأت تطلع، وحضن طويل، وكلمة بحبك بصوت واطي. أحلى ليلة.'],
];

Map<String, List<String>> _build(int l) {
  final d = <String>[], q = <String>[];
  for (final v in DV[l]) {
    for (final a in DA[l]) {
      for (final t in DT[l]) {
        d.add(l == 5 ? '$v $a $t.' : '$v $a {b} $t.');
      }
    }
  }
  for (final s in DS[l]) {
    for (final t in DP[l]) {
      q.add('$s $t${s.startsWith('إيه') ? '؟' : '.'}');
    }
  }
  final r = Random(l * 97 + 13);
  d.shuffle(r);
  q.shuffle(r);
  return {'ت': d.take(70).toList(), 'س': q};
}

final Map<int, Map<String, List<String>>> dk = {for (var l = 0; l < 8; l++) l: _build(l)};

String gen(String s, bool dare, bool af, bool bf) {
  var t = s;
  if (dare && af) {
    final w = t.split(' ');
    if (!w[0].endsWith('ي')) w[0] += 'ي';
    t = w.join(' ');
  }
  if (af) t = t.replaceAll('وإنت ', 'وإنتي ').replaceAll('متحكم', 'متحكمة').replaceAll('فكّرني', 'فكّريني');
  if (bf) {
    t = t.replaceAll('وهو ', 'وهي ').replaceAll('معصوب ', 'معصوبة ').replaceAll('عينيه', 'عينيها').replaceAll('يقولك', 'تقولك').replaceAll('يتحرك', 'تتحرك').replaceAll('نفسه', 'نفسها').replaceAll(' له ', ' لها ').replaceAll(' فيه', ' فيها').replaceAll(' عنه', ' عنها').replaceAll(' معاه', ' معاها');
  }
  return t;
}

const bg = Color(0xFF0B0508), wine = Color(0xFF7A0F2B), rose = Color(0xFFE11D48);
const gold = Color(0xFFF0B95A), cream = Color(0xFFF7EBE3), ink = Color(0xFF2A0713), mute = Color(0xFFB99AA3);
final sr = Random.secure();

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

Path _flame() => Path()
  ..moveTo(50, 12)
  ..cubicTo(58, 30, 78, 38, 78, 60)
  ..arcToPoint(const Offset(22, 60), radius: const Radius.circular(28), clockwise: true)
  ..cubicTo(22, 47, 28, 41, 34, 33)
  ..cubicTo(36, 41, 40, 45, 44, 47)
  ..cubicTo(44, 36, 42, 22, 50, 12)
  ..close();

Path _inner() => Path()
  ..moveTo(50, 44)
  ..cubicTo(54, 53, 63, 57, 63, 68)
  ..arcToPoint(const Offset(37, 68), radius: const Radius.circular(13), clockwise: true)
  ..cubicTo(37, 61, 41, 58, 44, 54)
  ..cubicTo(45, 58, 47, 60, 49, 61)
  ..cubicTo(48, 55, 48, 50, 50, 44)
  ..close();

class SplashPainter extends CustomPainter {
  final double t;
  SplashPainter(this.t);
  double e(double a, double b) => Curves.easeOutCubic.transform(((t - a) / (b - a)).clamp(0.0, 1.0));
  @override
  void paint(Canvas c, Size s) {
    for (var i = 0; i < 28; i++) {
      final q = (t * 1.3 + i * .137) % 1;
      final x = s.width * ((i * 53) % 100) / 100 + sin(q * 6 + i) * 14;
      final y = s.height * (1.05 - q * 1.1);
      c.drawCircle(Offset(x, y), 1.5 + (i % 3), Paint()..color = (i.isEven ? gold : rose).withValues(alpha: (1 - q) * .7));
    }
    final sz = min(s.width * .6, 240.0);
    c.save();
    c.translate((s.width - sz) / 2, s.height * .36 - sz / 2);
    c.scale(sz / 100);
    final glow = e(.45, 1.0);
    c.drawCircle(
        const Offset(50, 55),
        70,
        Paint()
          ..shader = RadialGradient(colors: [rose.withValues(alpha: .4 * glow), Colors.transparent])
              .createShader(Rect.fromCircle(center: const Offset(50, 55), radius: 70)));
    c.drawCircle(const Offset(50, 50), 46, Paint()..color = const Color(0xFF14060B).withValues(alpha: e(0, .3)));
    c.drawArc(Rect.fromCircle(center: const Offset(50, 50), radius: 46), -pi / 2, 2 * pi * e(0, .35), false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..color = gold);
    final f = _flame();
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..color = const Color(0xFFFF6B8A);
    for (final m in f.computeMetrics()) {
      c.drawPath(m.extractPath(0, m.length * e(.2, .6)), stroke);
    }
    c.drawPath(f, Paint()..color = rose.withValues(alpha: e(.55, .8)));
    c.save();
    c.translate(50, 68);
    c.scale(e(.7, .95));
    c.translate(-50, -68);
    c.drawPath(_inner(), Paint()..color = gold);
    c.restore();
    c.restore();
  }

  @override
  bool shouldRepaint(SplashPainter o) => o.t != t;
}

class Splash extends StatefulWidget {
  final VoidCallback onDone;
  const Splash({super.key, required this.onDone});
  @override
  State<Splash> createState() => _SpS();
}

class _SpS extends State<Splash> with SingleTickerProviderStateMixin {
  late final AnimationController ac = AnimationController(vsync: this, duration: const Duration(milliseconds: 3800))
    ..forward().whenComplete(widget.onDone);
  @override
  void dispose() {
    ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: widget.onDone,
        child: Scaffold(
          body: AnimatedBuilder(
            animation: ac,
            builder: (c, _) {
              final t = ac.value;
              double e(double a, double b) => ((t - a) / (b - a)).clamp(0.0, 1.0);
              return Container(
                decoration: const BoxDecoration(gradient: RadialGradient(colors: [wine, bg], radius: .95, center: Alignment(0, -.3))),
                child: Stack(children: [
                  Positioned.fill(child: CustomPaint(painter: SplashPainter(t))),
                  Align(
                    alignment: const Alignment(0, .5),
                    child: Opacity(
                      opacity: e(.55, .85),
                      child: Transform.translate(
                        offset: Offset(0, 20 * (1 - e(.55, .85))),
                        child: const Column(mainAxisSize: MainAxisSize.min, children: [
                          Text('ليلتنا', style: TextStyle(fontSize: 88, fontFamily: 'Lalezar', color: gold)),
                          Text('لعبة الأزواج', style: TextStyle(color: mute, fontSize: 18)),
                        ]),
                      ),
                    ),
                  ),
                  Align(
                    alignment: const Alignment(0, .93),
                    child: Opacity(opacity: e(.85, 1), child: const Text('Zero Dev · zerodev.site', style: TextStyle(color: mute, fontSize: 13))),
                  ),
                ]),
              );
            },
          ),
        ),
      );
}

class Root extends StatefulWidget {
  const Root({super.key});
  @override
  State<Root> createState() => _S();
}

class _S extends State<Root> {
  static const _chn = MethodChannel('disguise');
  bool sp = true, choose = false, wild = false, pick = false, timing = false, story = false, intro = false, fin = false, lastW = false;
  int scr = 0, prev = 1, deck = -1, cur = 0, n = 0, dn = 0, sk = 0, secs = 0, ch = 0, left = 0, dis = 0;
  final c1 = TextEditingController(), c2 = TextEditingController();
  List<String> P = ['أنا', 'شريكي'], fav = [];
  List<bool> fem = [false, true];
  List<int> sc = [0, 0];
  String txt = '', tag = '', dice = 'اضغط لفّ النرد';
  Timer? tm;
  final rnd = Random();
  final stk = <String, List<String>>{};

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) {
        setState(() {
          fav = p.getStringList('lf') ?? [];
          dis = p.getInt('dis') ?? 0;
        });
      }
    });
  }

  @override
  void dispose() {
    tm?.cancel();
    super.dispose();
  }

  int get lv => story && ch < CH.length ? CH[ch][0] as int : (deck >= 0 ? deck : ORDER[min(4, n ~/ 8)]);
  bool get hasTimer => !wild && !intro && tag == 'تحدي' && RegExp('دقيق|دقايق').hasMatch(txt);

  void go(int s) {
    tm?.cancel();
    setState(() {
      scr = s;
      timing = false;
    });
  }

  void start(bool st) {
    P = [c1.text.trim().isEmpty ? 'أنا' : c1.text.trim(), c2.text.trim().isEmpty ? 'شريكي' : c2.text.trim()];
    cur = 0;
    n = 0;
    dn = 0;
    sk = 0;
    sc = [0, 0];
    stk.clear();
    story = st;
    ch = 0;
    left = 0;
    intro = false;
    fin = false;
    lastW = false;
    go(2);
    next();
  }

  void next() {
    if (story) {
      if (ch >= CH.length) {
        setState(() {
          intro = true;
          fin = true;
          pick = false;
          wild = true;
          tag = 'النهاية';
          txt = 'الليلة خلصت... بس الحب لسه.';
        });
        return;
      }
      if (left == 0) {
        setState(() {
          intro = true;
          fin = false;
          pick = false;
          wild = true;
          left = 2;
          tag = 'الفصل ${ch + 1} · ${CH[ch][1]}';
          txt = (CH[ch][2] as String).replaceAll('{a}', P[0]).replaceAll('{b}', P[1]);
        });
        return;
      }
      draw();
      return;
    }
    if (choose) {
      setState(() {
        pick = true;
        intro = false;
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
    wild = !story && !lastW && sr.nextDouble() < .16;
    lastW = wild;
    if (wild) {
      s = '${SL[sr.nextInt(SL.length)]} ${SA[sr.nextInt(SA.length)]}';
      tag = 'مفاجأة';
    } else {
      final k = t ?? (rnd.nextDouble() < .3 ? 'س' : 'ت');
      s = _pop(lv, k);
      tag = k == 'س' ? 'سؤال' : 'تحدي';
    }
    s = gen(s, tag == 'تحدي', fem[cur], fem[1 - cur]).replaceAll('{a}', P[cur]).replaceAll('{b}', P[1 - cur]);
    if (story) {
      left--;
      if (left == 0) ch++;
    }
    HapticFeedback.lightImpact();
    setState(() {
      pick = false;
      intro = false;
      timing = false;
      txt = s;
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

  Future<void> clearFav() async {
    setState(() => fav = []);
    final p = await SharedPreferences.getInstance();
    await p.setStringList('lf', []);
  }

  Future<void> setDis(int i) async {
    try {
      await _chn.invokeMethod('set', i);
    } catch (_) {}
    setState(() => dis = i);
    final p = await SharedPreferences.getInstance();
    await p.setInt('dis', i);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اتغيّر. ممكن ياخد ثواني لحد ما شاشة الموبايل تتحدّث.')));
    }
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
    final l = lv;
    String r(List<String> x) => x[rnd.nextInt(x.length)];
    final s = l == 5 ? '${r(DV[l])} ${r(DA[l])} ${r(DT[l])}.' : '${r(DV[l])} ${r(DA[l])} {b} ${r(DT[l])}.';
    setState(() => dice = gen(s, true, fem[cur], fem[1 - cur]).replaceAll('{a}', P[cur]).replaceAll('{b}', P[1 - cur]));
  }

  Widget btn(String t, VoidCallback f, {bool main = false, bool sel = false, FaIconData? ic}) => Padding(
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
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (ic != null) FaIcon(ic, size: 18),
              if (ic != null && t.isNotEmpty) const SizedBox(width: 10),
              if (t.isNotEmpty) Flexible(child: Text(t, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, fontVariations: [FontVariation('wght', 800)]))),
            ],
          ),
        ),
      );

  Widget h(String t) => Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 6),
        child: Text(t, style: const TextStyle(fontSize: 30, fontFamily: 'Lalezar', color: gold)),
      );

  Widget chip(int i, String t, FaIconData ic) => ChoiceChip(
        label: Row(mainAxisSize: MainAxisSize.min, children: [FaIcon(ic, size: 14, color: Colors.white), const SizedBox(width: 8), Text(t)]),
        selected: deck == i,
        onSelected: (_) => setState(() => deck = i),
        selectedColor: const Color(0x55F0B95A),
        backgroundColor: const Color(0x14FFFFFF),
        side: const BorderSide(color: Color(0xFF4A1A2A)),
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

  Widget flipT(Widget w, Animation<double> a) => AnimatedBuilder(
        animation: a,
        child: w,
        builder: (c, ch) => Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, .001)
            ..rotateY((1 - a.value) * pi / 2),
          child: Opacity(opacity: a.value, child: ch),
        ),
      );

  Widget body() {
    switch (scr) {
      case 0:
        return Column(children: [
          Image.asset('assets/images/logo.png', width: 120),
          const Text('ليلتنا', style: TextStyle(fontSize: 64, fontFamily: 'Lalezar', color: gold)),
          const Text('لعبة كروت لشخصين بالغين. أكتر من 400 سؤال و500 تحدي في 8 حزم.', style: TextStyle(color: mute)),
          const SizedBox(height: 10),
          const Text('القواعد: أي حد يقول "فاصل" في أي وقت والكل يقف فوراً. التخطي مسموح من غير أسئلة. كل حاجة بالتراضي والاحترام.', style: TextStyle(color: mute, height: 1.7)),
          const SizedBox(height: 14),
          SizedBox(width: double.infinity, child: btn('أنا وشريكي فوق 18 وموافقين', () => go(1), main: true)),
        ]);
      case 1:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            h('مين بيلعب؟'),
            const Spacer(),
            IconButton(onPressed: () { prev = 1; go(8); }, icon: const FaIcon(FontAwesomeIcons.gear, size: 20, color: gold)),
          ]),
          TextField(controller: c1, maxLength: 20, decoration: InputDecoration(hintText: fem[0] ? 'اسم الشريكة الأولى' : 'اسم الشريك الأول (الراجل)', counterText: '', border: const OutlineInputBorder())),
          const SizedBox(height: 8),
          TextField(controller: c2, maxLength: 20, decoration: InputDecoration(hintText: fem[1] ? 'اسم الشريكة التانية (البنت)' : 'اسم الشريك التاني', counterText: '', border: const OutlineInputBorder())),
          SwitchListTile(value: fem[0], onChanged: (v) => setState(() => fem = [v, !v]), title: const Text('اعكس: الأول بنت والتاني راجل')),
          h('المستوى'),
          Wrap(spacing: 8, runSpacing: 4, children: [
            chip(-1, 'متدرج', FontAwesomeIcons.diceD6),
            for (final i in ORDER) chip(i, NM[i], EM[i]),
          ]),
          h('حزم خاصة'),
          Wrap(spacing: 8, runSpacing: 4, children: [for (final i in [5, 6, 7]) chip(i, NM[i], EM[i])]),
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(deck < 0 ? 'يبدأ رومانسي ويسخن شوية شوية لحد نار جداً' : DESC[deck], style: const TextStyle(color: mute)),
          ),
          SwitchListTile(value: choose, onChanged: (v) => setState(() => choose = v), title: const Text('الواحد يختار: سؤال ولا تحدي')),
          SizedBox(width: double.infinity, child: btn('يلا نولّع', () => start(false), main: true, ic: FontAwesomeIcons.fire)),
          SizedBox(width: double.infinity, child: btn('الليلة الكاملة (قصة بـ8 فصول)', () => start(true), ic: FontAwesomeIcons.bookOpen)),
        ]);
      case 2:
        return Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('الدور على ${P[cur]}', style: const TextStyle(fontSize: 24, fontFamily: 'Lalezar', color: gold)),
            story
                ? Text('فصل ${min(ch + 1, CH.length)}/${CH.length}', style: const TextStyle(color: mute))
                : Row(mainAxisSize: MainAxisSize.min, children: [
                    Text('كارت ${pick ? n + 1 : n} · ', style: const TextStyle(color: mute)),
                    FaIcon(EM[lv], size: 14, color: mute),
                    const SizedBox(width: 6),
                    Text(NM[lv], style: const TextStyle(color: mute)),
                  ]),
          ]),
          if (story) Padding(padding: const EdgeInsets.only(top: 6), child: LinearProgressIndicator(value: ch / CH.length, color: rose, backgroundColor: const Color(0xFF4A1A2A))),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            transitionBuilder: flipT,
            child: KeyedSubtree(
              key: ValueKey('$n$tag$pick$intro'),
              child: card(tag, txt,
                  w: wild,
                  extra: hasTimer
                      ? Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: timing
                              ? Text(secs == 0 ? 'خلص الوقت' : '${secs ~/ 60}:${(secs % 60).toString().padLeft(2, '0')}', style: const TextStyle(fontSize: 42, fontFamily: 'Lalezar', color: rose))
                              : OutlinedButton(onPressed: startTimer, child: const Text('ابدأ المؤقت')))
                      : null),
            ),
          ),
          if (intro)
            SizedBox(width: double.infinity, child: btn(fin ? 'رجوع للقائمة' : 'يلا نكمل', fin ? () => go(1) : () => draw(), main: true))
          else if (pick)
            Row(children: [Expanded(child: btn('سؤال', () => draw('س'), main: true)), Expanded(child: btn('تحدي', () => draw('ت'), main: true))])
          else
            Row(children: [
              Expanded(child: btn('اتنفذ +١', done, main: true)),
              Expanded(child: btn('تخطي', skip)),
              Expanded(child: btn('', save, ic: fav.contains(txt) ? FontAwesomeIcons.check : FontAwesomeIcons.heart)),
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
          if (fav.isEmpty) const Text.rich(TextSpan(style: TextStyle(color: mute), children: [TextSpan(text: 'لسه مفيش كروت. اضغط '), WidgetSpan(alignment: PlaceholderAlignment.middle, child: FaIcon(FontAwesomeIcons.heart, size: 14, color: rose)), TextSpan(text: ' على أي كارت يعجبك.')])),
          for (final f in fav) Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 12), decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFF4A1A2A)))), child: Text(f)),
        ]);
      case 8:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          h('الإعدادات'),
          const Text('الخصوصية: غيّر اسم وأيقونة التطبيق على شاشة الموبايل', style: TextStyle(color: mute)),
          const SizedBox(height: 8),
          for (var i = 0; i < DIS.length; i++) SizedBox(width: double.infinity, child: btn(DIS[i], () => setDis(i), sel: dis == i, ic: DISI[i])),
          const SizedBox(height: 8),
          SizedBox(width: double.infinity, child: btn('مسح المفضلة', clearFav)),
          h('عن التطبيق'),
          const Text('ليلتنا · إصدار 2.0', style: TextStyle(color: mute)),
          const Text('بيشتغل بالكامل من غير إنترنت.', style: TextStyle(color: mute)),
          const SizedBox(height: 8),
          const Text('المطور: Zero Dev', style: TextStyle(color: gold, fontSize: 18)),
          const SelectableText('zerodev.site', style: TextStyle(color: gold, fontSize: 18)),
          SizedBox(width: double.infinity, child: btn('رجوع', () => go(prev), main: true)),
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
    if (sp) return Splash(onDone: () { if (mounted && sp) setState(() => sp = false); });
    const tabs = [2, 4, 5, 6];
    final nav = tabs.contains(scr);
    return Scaffold(
      appBar: nav
          ? AppBar(
              backgroundColor: bg,
              title: Image.asset('assets/images/logo.png', height: 34),
              actions: [
                IconButton(onPressed: () { prev = scr; go(8); }, icon: const FaIcon(FontAwesomeIcons.gear, size: 20, color: mute)),
                TextButton(onPressed: () => go(3), child: const Text('فاصل', style: TextStyle(color: gold, fontWeight: FontWeight.w800))),
              ],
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
                BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.layerGroup, size: 20), label: 'الكروت'),
                BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.dice, size: 20), label: 'النرد'),
                BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.heart, size: 20), label: 'المفضلة'),
                BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.trophy, size: 20), label: 'النتيجة'),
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