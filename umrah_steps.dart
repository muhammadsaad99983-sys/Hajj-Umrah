import 'package:flutter/material.dart';

class UmrahStep {
  final String title;
  final String body;
  final String? arabic;

  const UmrahStep(this.title, this.body, {this.arabic});
}

const String kFolderTitle = 'آسان عمرہ قدم بقدم';

const String kSourceLine = '';

const List<UmrahStep> kUmrahSteps = [
  UmrahStep(
    'احرام کی تیاری',
    'حمام میں غیر ضروری بالوں کی صفائی کریں اور ناخن کاٹیں۔ پھر احرام کی نیت سے غسل کریں، ورنہ وضو کر لیں۔',
  ),
  UmrahStep(
    'احرام باندھنا',
    'ایک سفید چادر تہبند کی طرح باندھیں اور دوسری چادر اوڑھ لیں (دونوں بازو ڈھکے ہوئے ہوں)۔ اس وقت کنگھا کرنا اور بدن پر ہلکا سا عطر لگانا سنت ہے، کیونکہ ابھی احرام کی پابندیاں شروع نہیں ہوئیں۔ عورتیں اپنے کپڑوں میں ہی احرام کی نیت کریں۔',
  ),
  UmrahStep(
    'نفل نماز',
    'اب سر ڈھانپ کر دو رکعت نفل پڑھیں۔ (اگر نماز کا مکروہ وقت ہو تو نفل چھوڑ دیں۔)',
  ),
  UmrahStep(
    'نیت',
    'مرد سر کھلا رکھ کر، اور عورت سر ڈھانپ کر نیت کریں:',
    arabic:
        'اَللَّهُمَّ إِنِّي أُرِيدُ الْعُمْرَةَ فَيَسِّرْهَا لِي وَتَقَبَّلْهَا مِنِّي',
  ),
  UmrahStep(
    'تلبیہ',
    'نیت کرتے ہی مرد بلند آواز سے اور عورتیں آہستہ آواز سے تین بار پڑھیں:',
    arabic:
        'لَبَّيْكَ اللَّهُمَّ لَبَّيْكَ، لَبَّيْكَ لَا شَرِيكَ لَكَ لَبَّيْكَ، إِنَّ الْحَمْدَ وَالنِّعْمَةَ لَكَ وَالْمُلْكَ، لَا شَرِيكَ لَكَ',
  ),
  UmrahStep(
    'دعا',
    'درود شریف پڑھیں، پھر دعا مانگیں۔ ترجمہ: اے اللہ! میں آپ سے آپ کی رضا اور جنت مانگتا ہوں، اور آپ کی ناراضگی اور جہنم سے آپ ہی کی پناہ چاہتا ہوں۔ اس کے بعد جو دعائیں چاہیں مانگیں۔',
    arabic:
        'اَللَّهُمَّ إِنِّي أَسْأَلُكَ رِضَاكَ وَالْجَنَّةَ، وَأَعُوذُ بِكَ مِنْ غَضَبِكَ وَالنَّارِ',
  ),
  UmrahStep(
    'احرام کی پابندیاں',
    'تلبیہ پڑھتے ہی آپ پر احرام کی پابندیاں شروع ہو گئیں۔ لباس، جوتی، خوشبو اور شکار کی پابندیوں کی تفصیل کتاب میں ضرور دیکھیں اور ان پر عمل کریں۔',
  ),
  UmrahStep(
    'دورانِ سفر',
    'زیادہ سے زیادہ تلبیہ پڑھتے رہیں۔',
  ),
  UmrahStep(
    'مکہ مکرمہ',
    'ذوق و شوق، عظمت، محبت اور عاجزی کے ساتھ لبیک پڑھتے ہوئے اور دعائیں مانگتے ہوئے مکہ مکرمہ میں داخل ہوں۔',
  ),
  UmrahStep(
    'حرمِ شریف میں حاضری',
    'وضو کر کے حرم میں جائیں۔ پہلے سیدھا پاؤں اندر رکھیں اور یہ پڑھیں۔ پھر یہ کہیں: "اے اللہ! میں جتنی دیر اس مسجد میں رہوں، اتنی دیر کے لیے اعتکاف کی نیت کرتا ہوں۔"',
    arabic:
        'بِسْمِ اللهِ وَالصَّلَاةُ وَالسَّلَامُ عَلَى رَسُولِ اللهِ، اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ',
  ),
  UmrahStep(
    'خانہ کعبہ پر پہلی نظر',
    'بیت اللہ پر پہلی نظر پڑتے ہی یہ کہیں۔ پھر دونوں ہاتھ اٹھا کر خوب دعائیں مانگیں، کیونکہ یہ دعا کی قبولیت کا خاص موقع ہے۔',
    arabic: 'اَللهُ أَكْبَرُ، لَا إِلَهَ إِلَّا اللهُ وَاللهُ أَكْبَرُ، وَلِلَّهِ الْحَمْدُ',
  ),
  UmrahStep(
    'طواف کی تیاری',
    'باوضو ہونا ضروری ہے۔ تلبیہ پڑھنا بند کر دیں۔ مرد حضرات اضطباع کریں، یعنی سیدھا بازو چادر سے نکال لیں۔',
  ),
  UmrahStep(
    'طواف کی نیت',
    'حجرِ اسود کے بائیں طرف کھڑے ہو کر خانہ کعبہ کی طرف منہ کر کے نیت کریں: "اے اللہ! میں آپ کی رضا کے لیے عمرے کے طواف کی نیت کرتا ہوں۔ آپ میرے لیے آسان فرما دیجیے اور قبول فرما لیجیے۔"\n\nپھر حجرِ اسود کی سیدھ میں آ جائیں۔ جس طرح نماز شروع کرتے وقت ہاتھ اٹھاتے ہیں، اسی طرح دونوں ہاتھ کانوں تک اٹھا کر کہیں (عورتیں کندھوں تک)، پھر ہاتھ چھوڑ دیں اور اسی جگہ دوبارہ کھڑے کھڑے یہی کہتے ہوئے حجرِ اسود کا استلام کریں یا اشارہ کر کے ہاتھوں کو چوم لیں۔',
    arabic: 'بِسْمِ اللهِ اللهُ أَكْبَرُ وَلِلَّهِ الْحَمْدُ',
  ),
  UmrahStep(
    'طواف شروع',
    'اسی جگہ کھڑے کھڑے رخ تبدیل کریں کہ کعبہ شریف آپ کے بائیں طرف ہو جائے، اور طواف شروع کر دیں۔ مرد رمل کے ساتھ (تیز چل کر) طواف کریں، عورتیں رمل نہیں کریں گی۔ طواف کے دوران سینہ یا پیٹھ خانہ کعبہ کی طرف کرنا جائز نہیں۔',
  ),
  UmrahStep(
    'طواف کی دعائیں اور چکر',
    'حضور اکرم صلی اللہ علیہ وسلم سے یہ تین دعائیں طواف میں مانگنی ثابت ہیں:\n\n'
        'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ\n\n'
        'اللَّهُمَّ إِنِّي أَسْأَلُكَ الْعَفْوَ وَالْعَافِيَةَ فِي الدُّنْيَا وَالْآخِرَةِ\n\n'
        'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْكُفْرِ وَالْفَاقَةِ وَمَوَاقِفِ الْخِزْيِ فِي الدُّنْيَا وَالْآخِرَةِ',
    arabic:
        'سُبْحَانَ اللهِ وَالْحَمْدُ لِلَّهِ وَلَا إِلَهَ إِلَّا اللهُ وَاللهُ أَكْبَرُ',
  ),
  UmrahStep(
    'طواف ختم',
    'سات چکر پورے ہونے پر ایک مرتبہ پھر استلام یا اشارہ کر کے طواف ختم کر دیں۔',
  ),
  UmrahStep(
    'اضطباع ختم',
    'اب اضطباع ختم کر دیں، یعنی سیدھا کندھا بھی ڈھانپ لیں۔',
  ),
  UmrahStep(
    'دو رکعت نماز',
    'مقامِ ابراہیم علیہ السلام پر (ورنہ جہاں آسانی سے جگہ ملے) طواف کے بعد دو رکعت واجب نماز ادا کریں، اور پھر دعا کریں۔',
  ),
  UmrahStep(
    'ملتزم',
    'ملتزم پر جانا بھی افضل ہے، لیکن آج کل وہاں خوشبو ہوتی ہے۔ اس لیے احرام کی حالت میں وہاں نہ جائیں، یا پھر اپنے بدن اور کپڑوں کو اس خوشبو سے بچائے رکھیں اور اس سے چمٹ کر دعا کریں۔',
  ),
  UmrahStep(
    'آبِ زمزم',
    'قبلہ رخ کھڑے ہو کر بسم اللہ الرحمن الرحیم پڑھ کر سیدھے ہاتھ سے تین گھونٹ زمزم پئیں، پھر الحمدللہ کہیں اور یہ دعا مانگیں۔',
    arabic: 'اَللَّهُمَّ إِنِّي أَسْأَلُكَ عِلْمًا نَافِعًا وَرِزْقًا وَاسِعًا وَشِفَاءً مِنْ كُلِّ دَاءٍ',
  ),
  UmrahStep(
    'آخری استلام',
    'اب صفا کی سعی کے لیے روانہ ہوتے وقت ایک بار پھر حجرِ اسود کی سیدھ میں کھڑے ہو کر استلام کریں، اور پھر صفا پہاڑی کی طرف چلیں۔',
  ),
  UmrahStep(
    'سعی شروع',
    'صفا پر سعی کی نیت کریں: "اے اللہ! میں آپ کی رضا کی خاطر صفا اور مروہ کے درمیان سعی (سات پھیرے لگانے) کا ارادہ کرتا ہوں۔ آپ میرے لیے آسان فرما دیجیے اور قبول فرما لیجیے۔"\n\nپھر اللہ کی حمد و ثنا بیان کر کے ہاتھ اٹھائیں، خانہ کعبہ کی طرف رخ کریں اور خوب دعائیں مانگیں۔',
  ),
  UmrahStep(
    'مروہ کی طرف روانگی',
    'صفا سے اتر کر مروہ کی طرف چلیں۔ سبز ستونوں کے درمیان دوڑ کر چلیں (عورتیں اپنی عام رفتار سے چلیں)۔ صفا اور مروہ کے درمیان مانگنے کی ایک مسنون دعا یہ ہے:',
    arabic: 'رَبِّ اغْفِرْ وَارْحَمْ إِنَّكَ أَنْتَ الْأَعَزُّ الْأَكْرَمُ',
  ),
  UmrahStep(
    'مروہ پر پہنچ کر',
    'یہاں بھی قبلہ رخ ہو کر اسی طرح دعائیں کریں جیسے صفا پر کی تھیں۔ یہ سعی کا ایک پھیرا ہو گیا۔ اسی طرح سات پھیرے پورے کریں۔ ہر پھیرے میں جب صفا یا مروہ پر پہنچیں تو ہاتھ اٹھا کر قبلہ رخ ہو کر دعائیں مانگیں۔',
  ),
  UmrahStep(
    'سعی ختم',
    'ساتواں پھیرا مروہ پر ختم ہو گیا، سعی پوری ہو گئی۔ قبلہ رخ ہو کر ہاتھ اٹھا کر دعا کریں۔',
  ),
  UmrahStep(
    'حلق یا قصر',
    'مرد کا آخری کام: پورے سر کے بال منڈوائیں یا کٹوائیں۔ عورتیں اور مرد دونوں بال کٹوانے کے بارے میں تفصیل کتاب میں ضرور دیکھ لیں۔ سر منڈواتے وقت احتیاط کریں، خوشبودار صابن یا شیمپو وغیرہ نہ لگائیں۔',
  ),
];

class UmrahFolderScreen extends StatelessWidget {
  const UmrahFolderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text(kFolderTitle)),
        body: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            const _IntroCard(),
            for (var i = 0; i < kUmrahSteps.length; i++)
              _StepCard(number: i + 1, step: kUmrahSteps[i]),
            const _DoneCard(),
            const SizedBox(height: 16),
            Text(
              kSourceLine,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _IntroCard extends StatelessWidget {
  const _IntroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0B6B4F), Color(0xFF2E9D78)],
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: const Text(
        'عمرہ کا طریقہ پہلے کسی مستند کتاب میں توجہ سے پڑھ لیں۔ اس کے بعد نیچے دیے گئے نمبروں کی ترتیب سے ان شاءاللہ آپ آسانی سے عمرہ ادا کریں گے۔ اگر کسی جگہ کوئی بات سمجھ میں نہ آئے تو اس کی تفصیل کتاب میں ضرور دیکھ لیں۔',
        style: TextStyle(fontSize: 16, height: 1.8, color: Colors.white),
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final int number;
  final UmrahStep step;

  const _StepCard({required this.number, required this.step});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: const Color(0xFFF4FBF7),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFC9A227), width: 1.2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: theme.colorScheme.primary,
                  child: Text(
                    '$number',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    step.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              step.body,
              style: const TextStyle(fontSize: 16, height: 1.8),
            ),
            if (step.arabic != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5EE),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFC9A227)),
                ),
                child: Text(
                  step.arabic!,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontSize: 19,
                    height: 2,
                    color: Color(0xFF0B3D2E),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DoneCard extends StatelessWidget {
  const _DoneCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF4D6),
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'الحمدللہ! آپ کا عمرہ مکمل ہو گیا، احرام کی ساری پابندیاں ختم ہو گئیں۔ اللہ تعالیٰ اسے قبول فرمائے۔ آمین',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 17, height: 1.8, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
