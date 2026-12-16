import 'dart:async';
import 'dart:convert';
import 'dart:ui' show ImageFilter;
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

const HC = [
  Color(0xFFFFB347),
  Color(0xFFFF6A3D),
  Color(0xFFFF1E4D),
  Color(0xFFFF5C8A),
  Color(0xFFD946EF),
  Color(0xFF38BDF8),
  Color(0xFFF0B95A),
  Color(0xFFA78BFA),
];
const HI = [0, 1, 3, 0, 4, 2, 2, 0];
const NT = [2, 4, 7, 5, 6];
const NI = [FontAwesomeIcons.layerGroup, FontAwesomeIcons.dice, FontAwesomeIcons.penNib, FontAwesomeIcons.heart, FontAwesomeIcons.trophy];
const NL = ['الكروت', 'النرد', 'كروتي', 'المفضلة', 'النتيجة'];
const TMS = [0, 60, 120, 180, 300];
const TML = ['من غير مؤقت', 'دقيقة', 'دقيقتين', '٣ دقايق', '٥ دقايق'];

class Embers extends CustomPainter {
  final double t;
  final Color c;
  Embers(this.t, this.c);
  @override
  void paint(Canvas cv, Size s) {
    for (var i = 0; i < 26; i++) {
      final m = 2 + i % 3;
      final q = (t * m + i * .173) % 1;
      final x = s.width * (((i * 37) % 100) / 100) + sin(q * 7 + i) * 18;
      final y = s.height * (1.04 - q * 1.08);
      final r = 1.2 + (i % 4) * .9;
      cv.drawCircle(
        Offset(x, y),
        r,
        Paint()
          ..color = (i % 5 == 0 ? gold : c).withValues(alpha: (1 - q) * .55)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
      );
    }
  }

  @override
  bool shouldRepaint(Embers o) => o.t != t || o.c != c;
}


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

class _S extends State<Root> with SingleTickerProviderStateMixin {
  bool sp = true, choose = false, useCu = true, wild = false, pick = false, timing = false, story = false, intro = false, fin = false, lastW = false, cust = false;
  int scr = 0, prev = 1, deck = -1, cur = 0, n = 0, dn = 0, sk = 0, secs = 0, ch = 0, left = 0, cTm = 0;
  int eid = -1, elv = -1, etm = 0;
  String ety = 'ت';
  final c1 = TextEditingController(), c2 = TextEditingController(), ce = TextEditingController();
  List<String> P = ['أنا', 'شريكي'], fav = [];
  List<Map<String, dynamic>> cc = [];
  List<bool> fem = [false, true];
  List<int> sc = [0, 0];
  String txt = '', tag = '', dice = 'اضغط لفّ النرد';
  Timer? tm;
  final rnd = Random();
  final stk = <String, List<String>>{};
  late final AnimationController amb = AnimationController(vsync: this, duration: const Duration(seconds: 30))..repeat();

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (!mounted) return;
      final raw = p.getStringList('cc') ?? <String>[];
      final list = <Map<String, dynamic>>[];
      for (final e in raw) {
        try {
          list.add(Map<String, dynamic>.from(jsonDecode(e) as Map));
        } catch (_) {}
      }
      setState(() {
        fav = p.getStringList('lf') ?? <String>[];
        cc = list;
      });
    });
  }

  @override
  void dispose() {
    tm?.cancel();
    amb.dispose();
    c1.dispose();
    c2.dispose();
    ce.dispose();
    super.dispose();
  }

  int get lv => story && ch < CH.length ? CH[ch][0] as int : (deck >= 0 ? deck : ORDER[min(4, n ~/ 8)]);
  bool get hasTimer => !wild && !intro && tag == 'تحدي' && (cTm > 0 || RegExp('دقيق|دقايق').hasMatch(txt));
  Color get hc => HC[scr == 1 ? (deck >= 0 ? deck : 2) : (scr == 2 || scr == 4 ? lv : (scr == 9 ? (elv >= 0 ? elv : 6) : 2))];

  void snack(String s, {SnackBarAction? a}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(s),
      action: a,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 96),
      backgroundColor: const Color(0xFF2A0713),
    ));
  }

  void go(int s) {
    tm?.cancel();
    FocusManager.instance.primaryFocus?.unfocus();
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
    cust = false;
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
          cust = false;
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
          cust = false;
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
        cust = false;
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
      st = List<String>.of(dk[l]![t]!);
      if (useCu) {
        for (final m in cc) {
          if (m['ty'] == t && (m['lv'] == -1 || m['lv'] == l)) {
            for (var r = 0; r < 5; r++) {
              st.add('§${m['tm']}§${m['t']}');
            }
          }
        }
      }
      st.shuffle(rnd);
      stk[k] = st;
    }
    return st.removeLast();
  }

  void draw([String? t]) {
    tm?.cancel();
    n++;
    String s;
    cust = false;
    cTm = 0;
    wild = !story && !lastW && sr.nextDouble() < .16;
    lastW = wild;
    if (wild) {
      s = '${SL[sr.nextInt(SL.length)]} ${SA[sr.nextInt(SA.length)]}';
      tag = 'مفاجأة';
    } else {
      final k = t ?? (rnd.nextDouble() < .3 ? 'س' : 'ت');
      s = _pop(lv, k);
      tag = k == 'س' ? 'سؤال' : 'تحدي';
      if (s.startsWith('§')) {
        final i2 = s.indexOf('§', 1);
        cTm = int.tryParse(s.substring(1, i2)) ?? 0;
        s = s.substring(i2 + 1);
        cust = true;
      }
    }
    s = (cust ? s : gen(s, tag == 'تحدي', fem[cur], fem[1 - cur])).replaceAll('{a}', P[cur]).replaceAll('{b}', P[1 - cur]);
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

  Future<void> removeFav(int i) async {
    setState(() => fav = [...fav]..removeAt(i));
    final p = await SharedPreferences.getInstance();
    await p.setStringList('lf', fav);
  }

  Future<void> clearFav() async {
    setState(() => fav = []);
    final p = await SharedPreferences.getInstance();
    await p.setStringList('lf', []);
    if (mounted) snack('اتمسحت المفضلة.');
  }

  Future<void> persistCu() async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList('cc', cc.map((e) => jsonEncode(e)).toList());
  }

  void openEd([int i = -1]) {
    eid = i;
    if (i >= 0) {
      final m = cc[i];
      ce.text = m['t'] as String;
      ety = m['ty'] as String;
      elv = m['lv'] as int;
      etm = m['tm'] as int;
    } else {
      ce.clear();
      ety = 'ت';
      elv = -1;
      etm = 0;
    }
    go(9);
  }

  Future<void> saveCu() async {
    final t = ce.text.trim();
    if (t.length < 5) {
      snack('اكتب الكارت الأول. خمس حروف على الأقل.');
      return;
    }
    final m = <String, dynamic>{'t': t, 'ty': ety, 'lv': elv, 'tm': ety == 'ت' ? etm : 0};
    setState(() {
      final l = [...cc];
      if (eid >= 0) {
        l[eid] = m;
      } else {
        l.add(m);
      }
      cc = l;
      stk.clear();
    });
    await persistCu();
    if (!mounted) return;
    go(7);
    snack('اتحفظ الكارت.');
  }

  Future<void> delCu(int i) async {
    final old = cc[i];
    setState(() {
      cc = [...cc]..removeAt(i);
      stk.clear();
    });
    await persistCu();
    if (!mounted) return;
    snack('اتمسح الكارت.',
        a: SnackBarAction(
          label: 'تراجع',
          onPressed: () {
            setState(() {
              cc = [...cc]..insert(min(i, cc.length), old);
              stk.clear();
            });
            persistCu();
          },
        ));
  }

  Future<void> clearCu() async {
    setState(() {
      cc = [];
      stk.clear();
    });
    await persistCu();
    if (mounted) snack('اتمسحت كل كروتك.');
  }

  void ins(String tk) {
    final v = ce.value;
    final sel = v.selection;
    final a = sel.isValid ? sel.start : v.text.length;
    final b = sel.isValid ? sel.end : v.text.length;
    final nt = v.text.replaceRange(min(a, b), max(a, b), tk);
    ce.value = TextEditingValue(text: nt, selection: TextSelection.collapsed(offset: min(a, b) + tk.length));
    setState(() {});
  }

  void startTimer() {
    secs = cTm > 0 ? cTm : (txt.contains('٥ دقايق') ? 300 : txt.contains('٣ دقايق') ? 180 : txt.contains('دقيقتين') ? 120 : 60);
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
    HapticFeedback.mediumImpact();
    setState(() => dice = gen(s, true, fem[cur], fem[1 - cur]).replaceAll('{a}', P[cur]).replaceAll('{b}', P[1 - cur]));
  }

  // ---------- design kit ----------

  Widget btn(String t, VoidCallback f, {bool main = false, bool sel = false, FaIconData? ic, Color? c}) {
    final col = c ?? rose;
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Material(
        color: Colors.transparent,
        child: Ink(
          decoration: BoxDecoration(
            gradient: main ? LinearGradient(colors: [col, Color.lerp(col, wine, .55)!], begin: Alignment.topRight, end: Alignment.bottomLeft) : null,
            color: main ? null : (sel ? col.withValues(alpha: .22) : Colors.white.withValues(alpha: .07)),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: main ? Colors.white.withValues(alpha: .28) : (sel ? col : Colors.white.withValues(alpha: .13)), width: 1.4),
            boxShadow: main ? [BoxShadow(color: col.withValues(alpha: .45), blurRadius: 26, offset: const Offset(0, 8))] : null,
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              HapticFeedback.selectionClick();
              f();
            },
            child: Container(
              constraints: const BoxConstraints(minHeight: 56),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (ic != null) FaIcon(ic, size: 18, color: Colors.white),
                  if (ic != null && t.isNotEmpty) const SizedBox(width: 10),
                  if (t.isNotEmpty)
                    Flexible(
                      child: Text(
                        t,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget panel(Widget child, {EdgeInsets pad = const EdgeInsets.all(16), double r = 22, Color? edge}) => Container(
        width: double.infinity,
        padding: pad,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .05),
          borderRadius: BorderRadius.circular(r),
          border: Border.all(color: edge ?? Colors.white.withValues(alpha: .10)),
        ),
        child: child,
      );

  Widget h(String t, {String? sub}) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ShaderMask(
            shaderCallback: (r) => const LinearGradient(colors: [Colors.white, gold]).createShader(r),
            child: Text(t, style: const TextStyle(fontSize: 40, height: 1.2, fontFamily: 'Lalezar', color: Colors.white)),
          ),
          if (sub != null) Text(sub, style: const TextStyle(color: mute, height: 1.6)),
        ]),
      );

  Widget sec(String t) => Padding(
        padding: const EdgeInsets.only(top: 22, bottom: 10),
        child: Text(t, style: const TextStyle(fontSize: 22, fontFamily: 'Lalezar', color: gold)),
      );

  Widget pill(String t, bool sel, Color col, VoidCallback f, {FaIconData? ic}) => GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          f();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: sel ? col.withValues(alpha: .25) : Colors.white.withValues(alpha: .06),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: sel ? col : Colors.white.withValues(alpha: .12), width: sel ? 1.8 : 1.2),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (ic != null) FaIcon(ic, size: 14, color: sel ? col : mute),
            if (ic != null) const SizedBox(width: 8),
            Text(t, style: TextStyle(fontWeight: FontWeight.w700, color: sel ? Colors.white : mute)),
          ]),
        ),
      );

  Widget lvTile(int i, double w) {
    final sel = deck == i;
    final col = i < 0 ? gold : HC[i];
    final ic = i < 0 ? FontAwesomeIcons.diceD6 : EM[i];
    final nm = i < 0 ? 'متدرج' : NM[i];
    final ds = i < 0 ? 'يبدأ رومانسي ويسخن لحد نار جداً' : DESC[i];
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => deck = i);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: w,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: sel ? LinearGradient(colors: [col.withValues(alpha: .38), col.withValues(alpha: .07)], begin: Alignment.topRight, end: Alignment.bottomLeft) : null,
          color: sel ? null : Colors.white.withValues(alpha: .05),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: sel ? col : Colors.white.withValues(alpha: .10), width: sel ? 2 : 1.2),
          boxShadow: sel ? [BoxShadow(color: col.withValues(alpha: .40), blurRadius: 24)] : null,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(shape: BoxShape.circle, color: sel ? col : col.withValues(alpha: .16)),
            child: Center(child: FaIcon(ic, size: 18, color: sel ? ink : col)),
          ),
          const SizedBox(height: 12),
          Text(nm, style: const TextStyle(fontFamily: 'Lalezar', fontSize: 24, color: Colors.white)),
          const SizedBox(height: 2),
          Text(ds, style: const TextStyle(color: mute, fontSize: 12.5, height: 1.5)),
        ]),
      ),
    );
  }

  Widget levels(List<int> ids) => LayoutBuilder(
        builder: (c, bc) {
          final w = (bc.maxWidth - 10) / 2;
          return Wrap(spacing: 10, runSpacing: 10, children: [for (final i in ids) lvTile(i, w)]);
        },
      );

  Widget playerField(TextEditingController c, int i) {
    final side = BorderSide(color: Colors.white.withValues(alpha: .13));
    return TextField(
      controller: c,
      maxLength: 20,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      decoration: InputDecoration(
        counterText: '',
        hintText: i == 0 ? (fem[0] ? 'اسم الشريكة الأولى' : 'اسم الشريك الأول (الراجل)') : (fem[1] ? 'اسم الشريكة التانية (البنت)' : 'اسم الشريك التاني'),
        filled: true,
        fillColor: Colors.white.withValues(alpha: .06),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(14),
          child: FaIcon(fem[i] ? FontAwesomeIcons.venus : FontAwesomeIcons.mars, size: 20, color: fem[i] ? rose : const Color(0xFF38BDF8)),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: side),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: side),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: gold, width: 2)),
      ),
    );
  }

  Widget rule(FaIconData ic, String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(shape: BoxShape.circle, color: rose.withValues(alpha: .18)),
            child: Center(child: FaIcon(ic, size: 16, color: rose)),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(t, style: const TextStyle(fontSize: 16, height: 1.5))),
        ]),
      );

  Widget meter(int l) {
    final c = HC[l];
    return Row(children: [
      for (var i = 0; i < 5; i++)
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            height: 7,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: i <= HI[l] ? c : Colors.white.withValues(alpha: .10),
              borderRadius: BorderRadius.circular(9),
              boxShadow: i <= HI[l] ? [BoxShadow(color: c.withValues(alpha: .65), blurRadius: 10)] : null,
            ),
          ),
        ),
    ]);
  }

  Widget pChip(int i) {
    final on = cur == i;
    final col = HC[lv];
    return Expanded(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: on ? col.withValues(alpha: .20) : Colors.white.withValues(alpha: .05),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: on ? col : Colors.white.withValues(alpha: .10), width: on ? 1.8 : 1),
          boxShadow: on ? [BoxShadow(color: col.withValues(alpha: .30), blurRadius: 18)] : null,
        ),
        child: Row(children: [
          FaIcon(fem[i] ? FontAwesomeIcons.venus : FontAwesomeIcons.mars, size: 14, color: on ? col : mute),
          const SizedBox(width: 8),
          Expanded(child: Text(P[i], maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w800, color: on ? Colors.white : mute))),
          Text('${sc[i]}', style: TextStyle(fontFamily: 'Lalezar', fontSize: 24, color: on ? col : mute)),
        ]),
      ),
    );
  }

  Widget card(String tg, String t, {bool w = false, Widget? extra, Color? c, FaIconData? ic, bool mine = false}) {
    final col = w ? gold : (c ?? rose);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 14),
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [col, Colors.white.withValues(alpha: .9), col, Color.lerp(col, wine, .65)!],
          stops: const [0, .22, .58, 1],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(color: col.withValues(alpha: .50), blurRadius: 54, spreadRadius: -6),
          BoxShadow(color: Colors.black.withValues(alpha: .6), blurRadius: 20, offset: const Offset(0, 14)),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 22, 24, 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.lerp(const Color(0xFF1D0A15), col, .16)!, const Color(0xFF0B0509)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(children: [
          if (ic != null) Positioned(left: -26, bottom: -30, child: FaIcon(ic, size: 200, color: col.withValues(alpha: .07))),
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 320),
            child: SizedBox(
              width: double.infinity,
              child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  if (tg.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        color: col,
                        borderRadius: BorderRadius.circular(99),
                        boxShadow: [BoxShadow(color: col.withValues(alpha: .6), blurRadius: 14)],
                      ),
                      child: Text(tg, style: TextStyle(color: w ? ink : Colors.white, fontWeight: FontWeight.w800)),
                    ),
                  if (mine) const SizedBox(width: 8),
                  if (mine)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(99), border: Border.all(color: col.withValues(alpha: .7))),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        FaIcon(FontAwesomeIcons.penNib, size: 11, color: col),
                        const SizedBox(width: 6),
                        Text('كارتنا', style: TextStyle(color: col, fontWeight: FontWeight.w800, fontSize: 13)),
                      ]),
                    ),
                  const Spacer(),
                  if (ic != null) FaIcon(ic, size: 20, color: col),
                ]),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t, style: TextStyle(fontSize: t.length > 90 ? 27 : 33, height: 1.55, fontFamily: 'Lalezar', color: w ? gold : Colors.white)),
                    if (extra != null) extra,
                  ]),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: ic == null ? const SizedBox(height: 20) : Transform.rotate(angle: pi, child: FaIcon(ic, size: 20, color: col.withValues(alpha: .6))),
                ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }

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

  Widget backdrop(Color c) => Positioned.fill(
        child: Stack(children: [
          Positioned.fill(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              decoration: BoxDecoration(gradient: RadialGradient(center: const Alignment(0, -1.1), radius: 1.25, colors: [c.withValues(alpha: .32), Colors.transparent])),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: RadialGradient(center: const Alignment(-1, 1.1), radius: 1.0, colors: [wine.withValues(alpha: .55), Colors.transparent])),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(animation: amb, builder: (_, __) => CustomPaint(painter: Embers(amb.value, c))),
            ),
          ),
        ]),
      );

  Widget topBar() => Padding(
        padding: const EdgeInsets.fromLTRB(18, 10, 10, 0),
        child: Row(children: [
          Image.asset('assets/images/logo.png', height: 38),
          const SizedBox(width: 8),
          ShaderMask(
            shaderCallback: (r) => const LinearGradient(colors: [Color(0xFFFFE3A3), gold]).createShader(r),
            child: const Text('ليلتنا', style: TextStyle(fontSize: 30, fontFamily: 'Lalezar', color: Colors.white)),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => go(3),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: .07), borderRadius: BorderRadius.circular(99), border: Border.all(color: gold.withValues(alpha: .55))),
              child: const Row(mainAxisSize: MainAxisSize.min, children: [
                FaIcon(FontAwesomeIcons.circlePause, size: 14, color: gold),
                SizedBox(width: 8),
                Text('فاصل', style: TextStyle(color: gold, fontWeight: FontWeight.w800)),
              ]),
            ),
          ),
          IconButton(
            onPressed: () {
              prev = scr;
              go(8);
            },
            icon: const FaIcon(FontAwesomeIcons.gear, size: 20, color: mute),
          ),
        ]),
      );

  Widget navBar() => Positioned(
        left: 14,
        right: 14,
        bottom: 10 + MediaQuery.of(context).padding.bottom,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xCC12060C),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white.withValues(alpha: .12)),
                  ),
                  child: Row(children: [
                    for (var i = 0; i < NT.length; i++)
                      Expanded(
                        flex: scr == NT[i] ? 3 : 2,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            go(NT[i]);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 260),
                            curve: Curves.easeOutCubic,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              gradient: scr == NT[i] ? LinearGradient(colors: [hc, Color.lerp(hc, wine, .5)!]) : null,
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: scr == NT[i] ? [BoxShadow(color: hc.withValues(alpha: .5), blurRadius: 16)] : null,
                            ),
                            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                              FaIcon(NI[i], size: 18, color: scr == NT[i] ? Colors.white : mute),
                              if (scr == NT[i]) const SizedBox(width: 8),
                              if (scr == NT[i]) Flexible(child: Text(NL[i], maxLines: 1, overflow: TextOverflow.clip, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5, color: Colors.white))),
                            ]),
                          ),
                        ),
                      ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      );

  Widget tyTile(String k, String t, FaIconData ic) {
    final sel = ety == k;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() {
            ety = k;
            if (k == 'س') etm = 0;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            gradient: sel ? LinearGradient(colors: [rose.withValues(alpha: .45), rose.withValues(alpha: .10)], begin: Alignment.topRight, end: Alignment.bottomLeft) : null,
            color: sel ? null : Colors.white.withValues(alpha: .05),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: sel ? rose : Colors.white.withValues(alpha: .12), width: sel ? 2 : 1.2),
            boxShadow: sel ? [BoxShadow(color: rose.withValues(alpha: .35), blurRadius: 22)] : null,
          ),
          child: Column(children: [
            FaIcon(ic, size: 26, color: sel ? Colors.white : mute),
            const SizedBox(height: 8),
            Text(t, style: TextStyle(fontFamily: 'Lalezar', fontSize: 24, color: sel ? Colors.white : mute)),
          ]),
        ),
      ),
    );
  }

  Widget cuTile(int i) {
    final m = cc[i];
    final l = m['lv'] as int;
    final col = l >= 0 ? HC[l] : gold;
    final isQ = m['ty'] == 'س';
    final tmv = m['tm'] as int;
    final lt = l >= 0 ? NM[l] : 'كل المستويات';
    final extra = tmv > 0 ? ' · مؤقت ${tmv ~/ 60} د' : '';
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => openEd(i),
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .05),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: col.withValues(alpha: .5)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              FaIcon(isQ ? FontAwesomeIcons.circleQuestion : FontAwesomeIcons.bolt, size: 14, color: col),
              const SizedBox(width: 8),
              Text(isQ ? 'سؤال' : 'تحدي', style: TextStyle(fontWeight: FontWeight.w800, color: col)),
              Text(' · $lt$extra', style: const TextStyle(color: mute, fontSize: 13)),
              const Spacer(),
              GestureDetector(
                onTap: () => delCu(i),
                child: const Padding(padding: EdgeInsets.all(4), child: FaIcon(FontAwesomeIcons.trashCan, size: 16, color: mute)),
              ),
            ]),
            const SizedBox(height: 10),
            Text(m['t'] as String, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, height: 1.6)),
          ]),
        ),
      ),
    );
  }

  Widget favTile(int i) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .05),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: rose.withValues(alpha: .35)),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Padding(padding: EdgeInsets.only(top: 4), child: FaIcon(FontAwesomeIcons.heart, size: 16, color: rose)),
            const SizedBox(width: 12),
            Expanded(child: Text(fav[i], style: const TextStyle(fontSize: 16, height: 1.6))),
            IconButton(onPressed: () => removeFav(i), icon: const FaIcon(FontAwesomeIcons.xmark, size: 16, color: mute)),
          ]),
        ),
      );

  Widget statChip(FaIconData ic, String t) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: .05), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withValues(alpha: .10))),
          child: Column(children: [
            FaIcon(ic, size: 16, color: gold),
            const SizedBox(height: 6),
            Text(t, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
          ]),
        ),
      );

  Widget body() {
    switch (scr) {
      case 0:
        return Column(children: [
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [BoxShadow(color: rose.withValues(alpha: .55), blurRadius: 90, spreadRadius: 8)]),
            child: Image.asset('assets/images/logo.png', width: 128),
          ),
          const SizedBox(height: 6),
          ShaderMask(
            shaderCallback: (r) => const LinearGradient(colors: [Color(0xFFFFE3A3), gold, rose], begin: Alignment.topCenter, end: Alignment.bottomCenter).createShader(r),
            child: const Text('ليلتنا', style: TextStyle(fontSize: 100, height: 1.15, fontFamily: 'Lalezar', color: Colors.white)),
          ),
          const Text('لعبة كروت لشخصين بالغين', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text('أكتر من 400 سؤال و500 تحدي في 8 حزم. وكمان تقدروا تكتبوا كروتكم بنفسكم.', textAlign: TextAlign.center, style: TextStyle(color: mute, height: 1.7)),
          const SizedBox(height: 24),
          panel(Column(children: [
            rule(FontAwesomeIcons.circlePause, 'قول "فاصل" في أي وقت والكل يقف فورا.'),
            rule(FontAwesomeIcons.forwardStep, 'التخطي مسموح من غير أسئلة.'),
            rule(FontAwesomeIcons.handshake, 'كل حاجة بالتراضي والاحترام.'),
          ])),
          const SizedBox(height: 18),
          SizedBox(width: double.infinity, child: btn('أنا وشريكي فوق 18 وموافقين', () => go(1), main: true, ic: FontAwesomeIcons.check)),
        ]);
      case 1:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: h('مين بيلعب؟')),
            IconButton(
              onPressed: () {
                prev = 1;
                go(8);
              },
              icon: const FaIcon(FontAwesomeIcons.gear, size: 20, color: gold),
            ),
          ]),
          playerField(c1, 0),
          const SizedBox(height: 10),
          playerField(c2, 1),
          SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 4),
            value: fem[0],
            onChanged: (v) => setState(() => fem = [v, !v]),
            title: const Text('اعكس: الأول بنت والتاني راجل', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
          sec('المستوى'),
          levels([-1, ...ORDER]),
          sec('حزم خاصة'),
          levels([5, 6, 7]),
          const SizedBox(height: 14),
          panel(
            Column(children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: choose,
                onChanged: (v) => setState(() => choose = v),
                title: const Text('الواحد يختار: سؤال ولا تحدي', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: useCu,
                onChanged: (v) => setState(() {
                  useCu = v;
                  stk.clear();
                }),
                title: const Text('استخدم كروتي في اللعب', style: TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(cc.isEmpty ? 'لسه مكتبتوش كروت' : '${cc.length} كارت من تأليفكم', style: const TextStyle(color: mute)),
              ),
            ]),
          ),
          const SizedBox(height: 14),
          SizedBox(width: double.infinity, child: btn('يلا نولّع', () => start(false), main: true, ic: FontAwesomeIcons.fire)),
          SizedBox(width: double.infinity, child: btn('الليلة الكاملة (قصة بـ8 فصول)', () => start(true), ic: FontAwesomeIcons.bookOpen)),
          SizedBox(width: double.infinity, child: btn('أكتب كارت من عندي', () => openEd(), ic: FontAwesomeIcons.penNib, c: gold)),
        ]);
      case 2:
        {
          final col = HC[lv];
          return Column(children: [
            Row(children: [pChip(0), pChip(1)]),
            const SizedBox(height: 16),
            Row(children: [
              FaIcon(EM[lv], size: 15, color: col),
              const SizedBox(width: 8),
              Text(NM[lv], style: TextStyle(fontFamily: 'Lalezar', fontSize: 22, color: col)),
              const Spacer(),
              Text(story ? 'فصل ${min(ch + 1, CH.length)} من ${CH.length}' : 'كارت ${pick ? n + 1 : n}', style: const TextStyle(color: mute)),
            ]),
            const SizedBox(height: 8),
            if (story)
              ClipRRect(borderRadius: BorderRadius.circular(9), child: LinearProgressIndicator(value: ch / CH.length, minHeight: 7, color: col, backgroundColor: Colors.white12))
            else
              meter(lv),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 450),
              transitionBuilder: flipT,
              child: KeyedSubtree(
                key: ValueKey('$n$tag$pick$intro'),
                child: card(
                  tag,
                  txt,
                  w: wild,
                  c: col,
                  ic: EM[lv],
                  mine: cust && !wild,
                  extra: hasTimer
                      ? Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: timing
                              ? Text(secs == 0 ? 'خلص الوقت' : '${secs ~/ 60}:${(secs % 60).toString().padLeft(2, '0')}', style: TextStyle(fontSize: 48, fontFamily: 'Lalezar', color: col))
                              : Align(alignment: Alignment.centerRight, child: pill('ابدأ المؤقت', false, col, startTimer, ic: FontAwesomeIcons.stopwatch)),
                        )
                      : null,
                ),
              ),
            ),
            if (intro)
              SizedBox(width: double.infinity, child: btn(fin ? 'رجوع للقائمة' : 'يلا نكمل', fin ? () => go(1) : () => draw(), main: true, c: col))
            else if (pick)
              Row(children: [
                Expanded(child: btn('سؤال', () => draw('س'), main: true, ic: FontAwesomeIcons.circleQuestion, c: col)),
                Expanded(child: btn('تحدي', () => draw('ت'), main: true, ic: FontAwesomeIcons.bolt, c: col)),
              ])
            else
              Row(children: [
                Expanded(flex: 3, child: btn('اتنفذ +١', done, main: true, ic: FontAwesomeIcons.check, c: col)),
                Expanded(flex: 2, child: btn('تخطي', skip, ic: FontAwesomeIcons.forwardStep)),
                Expanded(flex: 1, child: btn('', save, ic: fav.contains(txt) ? FontAwesomeIcons.check : FontAwesomeIcons.heart, sel: fav.contains(txt))),
              ]),
          ]);
        }
      case 3:
        return Column(children: [
          const SizedBox(height: 70),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(shape: BoxShape.circle, color: gold.withValues(alpha: .12), border: Border.all(color: gold, width: 2), boxShadow: [BoxShadow(color: gold.withValues(alpha: .35), blurRadius: 50)]),
            child: const Center(child: FaIcon(FontAwesomeIcons.pause, size: 44, color: gold)),
          ),
          h('فاصل'),
          const Text('خدوا راحتكم. مفيش أي ضغط. اتكلموا لو حابين، وكملوا لما تبقوا جاهزين.', textAlign: TextAlign.center, style: TextStyle(color: mute, height: 1.8, fontSize: 16)),
          const SizedBox(height: 24),
          SizedBox(width: double.infinity, child: btn('نكمل', () => go(2), main: true, ic: FontAwesomeIcons.play)),
        ]);
      case 4:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          h('النرد', sub: 'لفّ النرد وخلّي القدر يختار الحركة.'),
          card('نرد', dice, c: HC[lv], ic: FontAwesomeIcons.diceD6),
          SizedBox(width: double.infinity, child: btn('لفّ النرد', roll, main: true, ic: FontAwesomeIcons.dice, c: HC[lv])),
        ]);
      case 5:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          h('المفضلة', sub: fav.isEmpty ? null : '${fav.length} كارت محفوظ'),
          if (fav.isEmpty)
            panel(Text.rich(
              const TextSpan(style: TextStyle(color: mute, height: 1.8), children: [
                TextSpan(text: 'لسه مفيش كروت. اضغط '),
                WidgetSpan(alignment: PlaceholderAlignment.middle, child: FaIcon(FontAwesomeIcons.heart, size: 14, color: rose)),
                TextSpan(text: ' على أي كارت يعجبك وهيتحفظ هنا.'),
              ]),
            )),
          for (var i = 0; i < fav.length; i++) favTile(i),
        ]);
      case 7:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          h('كروتي', sub: cc.isEmpty ? 'اكتب كروت من عندك وهتظهر وسط الكروت في اللعب.' : '${cc.length} كارت من تأليفكم. بيظهروا وسط الكروت في اللعب.'),
          SizedBox(width: double.infinity, child: btn('كارت جديد', () => openEd(), main: true, ic: FontAwesomeIcons.plus, c: gold)),
          const SizedBox(height: 10),
          if (cc.isEmpty)
            panel(Column(children: [
              const SizedBox(height: 8),
              const FaIcon(FontAwesomeIcons.penNib, size: 40, color: gold),
              const SizedBox(height: 14),
              const Text('لسه مفيش كروت', style: TextStyle(fontFamily: 'Lalezar', fontSize: 26)),
              const SizedBox(height: 4),
              const Text('دوس "كارت جديد" واكتب أول سؤال أو تحدي بصوتكم إنتو.', textAlign: TextAlign.center, style: TextStyle(color: mute, height: 1.7)),
              const SizedBox(height: 8),
            ])),
          for (var i = 0; i < cc.length; i++) cuTile(i),
        ]);
      case 8:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          h('الإعدادات'),
          SizedBox(width: double.infinity, child: btn('مسح المفضلة', clearFav, ic: FontAwesomeIcons.heartCrack)),
          SizedBox(width: double.infinity, child: btn('مسح كل كروتي', clearCu, ic: FontAwesomeIcons.trashCan)),
          sec('عن التطبيق'),
          panel(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('ليلتنا · إصدار 3.0', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
            const SizedBox(height: 4),
            const Text('بيشتغل بالكامل من غير إنترنت.', style: TextStyle(color: mute)),
            const SizedBox(height: 12),
            const Text('المطور: Zero Dev', style: TextStyle(color: gold, fontSize: 18)),
            const SelectableText('zerodev.site', style: TextStyle(color: gold, fontSize: 18)),
          ])),
          const SizedBox(height: 12),
          SizedBox(width: double.infinity, child: btn('رجوع', () => go(prev), main: true)),
        ]);
      case 9:
        {
          final col = elv >= 0 ? HC[elv] : gold;
          final pv = ce.text.trim().isEmpty ? 'اكتب كارتك تحت وهتشوفه هنا لحظة بلحظة.' : ce.text.trim().replaceAll('{a}', 'اللاعب').replaceAll('{b}', 'شريكه');
          final side = BorderSide(color: Colors.white.withValues(alpha: .13));
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: h(eid >= 0 ? 'عدّل الكارت' : 'كارت جديد')),
              IconButton(onPressed: () => go(7), icon: const FaIcon(FontAwesomeIcons.xmark, size: 22, color: mute)),
            ]),
            card(ety == 'س' ? 'سؤال' : 'تحدي', pv, c: col, ic: elv >= 0 ? EM[elv] : FontAwesomeIcons.penNib, mine: true),
            sec('نوع الكارت'),
            Row(children: [tyTile('س', 'سؤال', FontAwesomeIcons.circleQuestion), tyTile('ت', 'تحدي', FontAwesomeIcons.bolt)]),
            sec('اكتب كارتك'),
            TextField(
              controller: ce,
              onChanged: (_) => setState(() {}),
              minLines: 5,
              maxLines: 10,
              maxLength: 300,
              style: const TextStyle(fontSize: 18, height: 1.7),
              decoration: InputDecoration(
                hintText: ety == 'س' ? 'مثال: إيه أحلى ذكرى ليك معايا؟' : 'مثال: {a} يعمل مساج لـ{b} لمدة دقيقتين من غير كلام.',
                filled: true,
                fillColor: Colors.white.withValues(alpha: .06),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: side),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: side),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide(color: col, width: 2)),
              ),
            ),
            const SizedBox(height: 4),
            const Text('دوس على الأسماء عشان تتحط في الكارت وتتبدّل باسم اللاعب الحقيقي وقت اللعب.', style: TextStyle(color: mute, fontSize: 13, height: 1.6)),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              pill('اسم اللاعب', false, gold, () => ins('{a}'), ic: FontAwesomeIcons.user),
              pill('اسم الشريك', false, gold, () => ins('{b}'), ic: FontAwesomeIcons.userGroup),
            ]),
            sec('يظهر في أي مستوى؟'),
            Wrap(spacing: 8, runSpacing: 8, children: [
              pill('كل المستويات', elv == -1, gold, () => setState(() => elv = -1), ic: FontAwesomeIcons.layerGroup),
              for (var i = 0; i < 8; i++) pill(NM[i], elv == i, HC[i], () => setState(() => elv = i), ic: EM[i]),
            ]),
            if (ety == 'ت') sec('مؤقت'),
            if (ety == 'ت')
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (var i = 0; i < TMS.length; i++) pill(TML[i], etm == TMS[i], gold, () => setState(() => etm = TMS[i]), ic: i == 0 ? null : FontAwesomeIcons.stopwatch),
              ]),
            const SizedBox(height: 22),
            SizedBox(width: double.infinity, child: btn('احفظ الكارت', saveCu, main: true, ic: FontAwesomeIcons.floppyDisk, c: col)),
            if (eid >= 0)
              SizedBox(
                width: double.infinity,
                child: btn('امسح الكارت', () {
                  delCu(eid);
                  go(7);
                }, ic: FontAwesomeIcons.trashCan),
              ),
          ]);
        }
      default:
        {
          final lead = sc[0] == sc[1] ? -1 : (sc[0] > sc[1] ? 0 : 1);
          Widget box(int i) => Expanded(
                child: Container(
                  margin: const EdgeInsets.all(5),
                  padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [(lead == i ? gold : rose).withValues(alpha: .28), Colors.white.withValues(alpha: .03)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: lead == i ? gold : Colors.white.withValues(alpha: .12), width: lead == i ? 2 : 1.2),
                    boxShadow: lead == i ? [BoxShadow(color: gold.withValues(alpha: .35), blurRadius: 30)] : null,
                  ),
                  child: Column(children: [
                    if (lead == i) const FaIcon(FontAwesomeIcons.crown, size: 22, color: gold) else const SizedBox(height: 22),
                    const SizedBox(height: 8),
                    Text(P[i], maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                    ShaderMask(
                      shaderCallback: (r) => const LinearGradient(colors: [Colors.white, gold], begin: Alignment.topCenter, end: Alignment.bottomCenter).createShader(r),
                      child: Text('${sc[i]}', style: const TextStyle(fontSize: 88, height: 1.2, fontFamily: 'Lalezar', color: Colors.white)),
                    ),
                  ]),
                ),
              );
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            h('النتيجة'),
            Row(children: [box(0), box(1)]),
            const SizedBox(height: 10),
            Row(children: [
              statChip(FontAwesomeIcons.layerGroup, 'اتلعب $n'),
              statChip(FontAwesomeIcons.check, 'اتنفذ $dn'),
              statChip(FontAwesomeIcons.forwardStep, 'اتخطى $sk'),
            ]),
            const SizedBox(height: 14),
            SizedBox(width: double.infinity, child: btn('جلسة جديدة', () => go(1), main: true, ic: FontAwesomeIcons.rotateRight)),
          ]);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (sp) {
      return Splash(onDone: () {
        if (mounted && sp) setState(() => sp = false);
      });
    }
    final nav = NT.contains(scr);
    return Scaffold(
      body: Stack(children: [
        backdrop(hc),
        SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: Column(children: [
                if (nav) topBar(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(18, 6, 18, nav ? 120 : 32),
                    child: body(),
                  ),
                ),
              ]),
            ),
          ),
        ),
        if (nav) navBar(),
      ]),
    );
  }
}
