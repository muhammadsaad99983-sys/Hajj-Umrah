import 'package:flutter/material.dart';

class ContentItem {
  final String title;
  final String body;
  final String? arabic;

  const ContentItem(this.title, this.body, {this.arabic});
}

// ---------------- Folder: Hajj and Umrah duas ----------------

const String kDuasFolderTitle = 'حج و عمرہ کی مسنون دعائیں';

const List<ContentItem> kDuas = [
  ContentItem(
    'سفر شروع کرنے کی دعا',
    'جو شخص سفر کے لیے گھر سے روانہ ہوتے وقت یہ دعا پڑھے گا، وہ شیطان اور درندوں سے محفوظ رہے گا اور اس کا مشکل کام آسان ہو جائے گا۔',
    arabic: 'بِسْمِ اللهِ تَوَكَّلْتُ عَلَى اللهِ، لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللهِ\n\nاَللّٰهُمَّ إِنَّا نَسْأَلُكَ فِي سَفَرِنَا هٰذَا الْبِرَّ وَالتَّقْوٰى، وَمِنَ الْعَمَلِ مَا تَرْضٰى، اَللّٰهُمَّ هَوِّنْ عَلَيْنَا سَفَرَنَا هٰذَا وَاطْوِ عَنَّا بُعْدَهُ',
  ),
  ContentItem(
    'ہوائی جہاز پر سوار ہونے کی دعا',
    'جب جہاز یا کوئی اور سواری پر سوار ہونے لگیں تو بسم اللہ پڑھ کر یہ دعا پڑھیں۔ (سورۃ الزخرف: 13-14)',
    arabic: 'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هٰذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَىٰ رَبِّنَا لَمُنْقَلِبُونَ',
  ),
  ContentItem(
    'کسی منزل پر اترنے کی دعا',
    'سفر میں جب کسی جگہ پڑاؤ کریں تو یہ دعا پڑھیں۔ (سورۃ المؤمنون: 29)',
    arabic: 'رَبِّ أَنْزِلْنِي مُنْزَلًا مُبَارَكًا وَأَنْتَ خَيْرُ الْمُنْزِلِينَ',
  ),
  ContentItem(
    'سمندر کے اوپر سے گزرتے ہوئے جہاز میں پڑھنے کی دعا',
    'جب جہاز پرواز کر کے سمندر کے اوپر سے گزرے تو یہ دعا پڑھیں۔ (سورۃ ہود: 41، سورۃ الزمر: 67)',
    arabic: 'بِسْمِ اللهِ مَجْرٰىهَا وَمُرْسٰىهَا، إِنَّ رَبِّي لَغَفُورٌ رَّحِيمٌ\n\nوَمَا قَدَرُوا اللهَ حَقَّ قَدْرِهِ وَالْأَرْضُ جَمِيعًا قَبْضَتُهُ يَوْمَ الْقِيَامَةِ وَالسَّمَاوَاتُ مَطْوِيَّاتٌ بِيَمِينِهِ، سُبْحَانَهُ وَتَعَالَى عَمَّا يُشْرِكُونَ',
  ),
  ContentItem(
    'دورانِ سفر پڑھنے کی دعا',
    'سفر کے دوران یہ دعا پڑھتے رہیں۔ (مسلم شریف)',
    arabic: 'اَللّٰهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ وَعْثَاءِ السَّفَرِ، وَكَآبَةِ الْمَنْظَرِ، وَسُوءِ الْمُنْقَلَبِ فِي الْمَالِ وَالْأَهْلِ',
  ),
];

// ---------------- Folder: Hajj posts ----------------

const String kPostsFolderTitle = 'حج کے افعال (پوسٹس)';

const List<ContentItem> kPosts = [
  ContentItem(
    'وسعت کے باوجود حج نہ کرنا',
    'حضرت علی رضی اللہ عنہ سے روایت ہے کہ رسول اللہ ﷺ نے فرمایا: "جس شخص کے پاس سفرِ حج کا ضروری سامان موجود ہو اور سواری بھی میسر ہو جو اسے بیت اللہ تک پہنچا دے، اور یہ شخص پھر بھی حج نہ کرے تو کوئی فرق نہیں پڑتا کہ یہ یہودی ہو کر مرے یا نصرانی ہو کر، اس لیے کہ اللہ تعالیٰ کا ارشاد ہے: بیت اللہ کا حج ان لوگوں پر فرض ہے جو اس تک جانے کی طاقت رکھتے ہوں۔"\n\n(سنن الترمذی: ج1 ص288، باب ماجاء فی التغلیظ فی ترک الحج)',
  ),
  ContentItem(
    'حج کی فضیلت',
    'حضرت ابوہریرہ رضی اللہ عنہ سے روایت ہے کہ میں نے رسول اکرم ﷺ کو یہ فرماتے ہوئے سنا کہ "جس نے حج کیا اور حج میں کوئی فحش اور بے ہودہ بات نہیں کی اور نہ ہی اللہ تعالیٰ کی نافرمانی کی تو (گناہوں سے پاک) اس طرح لوٹتا ہے جیسے اس کی ماں نے اسے آج ہی جنم دیا ہو۔"\n\n(صحیح البخاری: ج2 ص206، کتاب الحج، باب فضل الحج المبرور)',
  ),
  ContentItem(
    'حج کے پانچ مقامات کون سے ہیں؟',
    '1. بیت اللہ\n2. صفا و مروہ\n3. منیٰ\n4. مزدلفہ\n5. عرفات',
  ),
  ContentItem(
    'حج کی سات عبادتیں کون سی ہیں؟',
    '1. احرام\n2. طواف\n3. سعی\n4. وقوف\n5. رمی\n6. حلق یا قصر\n7. قربانی',
  ),
  ContentItem(
    'حج کسے کہتے ہیں؟',
    'پانچ دنوں میں، پانچ مقامات پر سات عبادتوں کے کرنے کا نام حج ہے۔',
  ),
  ContentItem(
    'حج کے پہلے دن (8 ذوالحجہ) کے افعال',
    '1. احرام باندھنا\n2. نیت کرنا\n3. تلبیہ پڑھنا\n4. منیٰ روانگی\n5. وقوفِ منیٰ',
    arabic: 'نیت:\nاَللَّهُمَّ إِنِّي أُرِيدُ الْحَجَّ فَيَسِّرْهُ لِي وَتَقَبَّلْهُ مِنِّي\n\nتلبیہ:\nلَبَّيْكَ اللَّهُمَّ لَبَّيْكَ، لَبَّيْكَ لَا شَرِيكَ لَكَ لَبَّيْكَ، إِنَّ الْحَمْدَ وَالنِّعْمَةَ لَكَ وَالْمُلْكَ، لَا شَرِيكَ لَكَ',
  ),
  ContentItem(
    'حج کے دوسرے دن (9 ذوالحجہ) کے افعال',
    '1. فجر اور تکبیرات تشریق\n2. عرفات روانگی\n3. ظہر اور عصر\n4. وقوفِ عرفات\n5. مزدلفہ روانگی\n6. مغرب اور عشاء',
  ),
  ContentItem(
    'حج کے تیسرے دن (10 ذوالحجہ) کے افعال',
    '1. وقوفِ مزدلفہ\n2. منیٰ روانگی\n3. رمی\n4. قربانی کرنا\n5. حلق یا قصر\n6. طواف زیارت',
  ),
  ContentItem(
    'حج کے چوتھے دن (11 ذوالحجہ) کے افعال',
    '1. تینوں جمرات کی رمی\n2. قربانی (اگر پہلے نہ کی ہو)\n3. حلق (قربانی کے بعد)\n4. طواف زیارت (اگر پہلے نہ کیا ہو)',
  ),
  ContentItem(
    'حج کے پانچویں دن (12 ذوالحجہ) کے افعال',
    '1. تینوں جمرات کی رمی\n2. قربانی (اگر پہلے نہ کی ہو)\n3. حلق (قربانی کے بعد)\n4. طواف زیارت (اگر پہلے نہ کیا ہو)',
  ),
  ContentItem(
    'حج کے ایام و اعمال ایک نظر میں',
    'پہلا دن (8 ذوالحجہ): منیٰ میں آمد۔ پانچ نمازوں کی ادائیگی (ظہر، عصر، مغرب، عشاء، 9 کی فجر)۔ رات منیٰ میں قیام۔\n\n'
        'دوسرا دن (9 ذوالحجہ): نمازِ فجر کے بعد عرفات کی تیاری۔ وقوفِ عرفات، عرفات میں ظہر اور عصر۔ مزدلفہ میں اکٹھی مغرب و عشاء۔\n\n'
        'تیسرا دن (10 ذوالحجہ): مزدلفہ میں فجر کے بعد وقوف، پھر منیٰ روانگی۔ عام کپڑوں میں طواف زیارت، رات منیٰ میں قیام۔ جمرہ عقبہ کی رمی، قربانی اور حلق یا قصر (ترتیب وار)۔\n\n'
        'چوتھا دن (11 ذوالحجہ): رات منیٰ میں قیام۔ تینوں جمرات کی رمی (زوال تا غروبِ صادق)۔ طواف زیارت نہیں کیا تو آج کر لیا جائے۔\n\n'
        'پانچواں دن (12 ذوالحجہ): تینوں جمرات کی رمی (زوال تا غروبِ صادق)۔ طواف زیارت نہیں کیا تو آج کر لیا جائے۔ مکہ جانے کا اختیار ہے، اور اگر رات منیٰ میں ٹھہریں تو 13 ذوالحجہ کو رمی واجب ہے۔\n\n'
        'نوٹ: طوافِ وداع وطن واپسی سے پہلے کر لیا جائے۔',
  ),
];

// ---------------- Screens ----------------

class ContentFolderScreen extends StatelessWidget {
  final String title;
  final List<ContentItem> items;

  const ContentFolderScreen({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: items.length,
          itemBuilder: (context, i) {
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text(
                  items[i].title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                ),
                trailing: const Icon(Icons.chevron_left),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => ContentPageScreen(item: items[i])),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ContentPageScreen extends StatelessWidget {
  final ContentItem item;

  const ContentPageScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(item.title)),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              item.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (item.arabic != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5EE),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFC9A227)),
                ),
                child: Text(
                  item.arabic!,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontSize: 20,
                    height: 2,
                    color: Color(0xFF0B3D2E),
                  ),
                ),
              ),
            if (item.arabic != null) const SizedBox(height: 16),
            Text(
              item.body,
              style: const TextStyle(fontSize: 17, height: 1.8),
            ),
          ],
        ),
      ),
    );
  }
}
