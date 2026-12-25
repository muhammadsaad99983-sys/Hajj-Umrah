import 'package:flutter/foundation.dart';

/// Current language code: 'ur', 'en' or 'ar'.
final ValueNotifier<String> appLang = ValueNotifier<String>('ur');

const Map<String, Map<String, String>> _strings = {
  'app': {
    'ur': 'آسان حج و عمرہ',
    'en': 'Aasan Hajj & Umrah',
    'ar': 'حج وعمرة ميسّر',
  },
  'tab_hajj': {'ur': 'مناسکِ حج', 'en': 'Hajj Rites', 'ar': 'مناسك الحج'},
  'tab_home': {'ur': 'رئیسی', 'en': 'Home', 'ar': 'الرئيسية'},
  'tab_umrah': {'ur': 'مناسکِ عمرہ', 'en': 'Umrah Rites', 'ar': 'مناسك العمرة'},
  'language': {'ur': 'زبان', 'en': 'Language', 'ar': 'اللغة'},
  'content_soon': {
    'ur': 'یہ مواد جلد شامل کیا جائے گا۔',
    'en': 'Content will be added soon.',
    'ar': 'سيُضاف المحتوى قريبًا.',
  },

  // Tawaf counter
  'tawaf_of': {'ur': 'من 7', 'en': 'of 7', 'ar': 'من 7'},
  'tawaf_plus': {
    'ur': 'ایک چکر مکمل کیا',
    'en': 'Completed one round',
    'ar': 'أكملتُ شوطًا',
  },
  'tawaf_undo': {'ur': 'ایک واپس', 'en': 'Undo', 'ar': 'تراجع'},
  'tawaf_reset': {'ur': 'دوبارہ شروع کریں', 'en': 'Start again', 'ar': 'ابدأ من جديد'},
  'tawaf_done': {
    'ur': 'طواف مکمل ہوگیا۔ ماشاءاللہ!',
    'en': 'Tawaf completed. Masha Allah!',
    'ar': 'تم إكمال الطواف. ماشاء الله!',
  },

  // Home tiles
  'tile_tawaf': {
    'ur': 'طواف کاؤنٹر',
    'en': 'Tawaf Counter',
    'ar': 'عداد الطواف',
  },
  'tile_hajj_rites': {'ur': 'ارکانِ حج', 'en': 'Hajj Pillars', 'ar': 'أركان الحج'},
  'tile_hajj_types': {'ur': 'حج کی اقسام', 'en': 'Types of Hajj', 'ar': 'أنواع الحج'},
  'tile_hajj_virtue': {'ur': 'فضیلتِ حج', 'en': 'Virtues of Hajj', 'ar': 'فضل الحج وثوابه'},
  'tile_hajj_journey': {'ur': 'حج کا سفر', 'en': 'Hajj Journey', 'ar': 'رحلة الحج'},
  'tile_ihram_rules': {
    'ur': 'احرام کی پابندیاں',
    'en': 'Ihram Restrictions',
    'ar': 'محظورات الإحرام',
  },
  'tile_hajj_wajibat': {'ur': 'حج کے واجبات', 'en': 'Obligations of Hajj', 'ar': 'واجبات الحج'},
  'tile_sacred_places': {'ur': 'مشاعرِ مقدسہ', 'en': 'Sacred Sites', 'ar': 'المشاعر المقدسة'},
  'tile_umrah_ihram': {'ur': 'احرام کا لباس', 'en': 'Ihram Attire', 'ar': 'لباس الإحرام'},
  'tile_umrah_rites': {
    'ur': 'ارکانِ عمرہ',
    'en': 'Umrah Pillars',
    'ar': 'أركان العمرة وواجباتها',
  },
  'tile_umrah_virtue': {'ur': 'فضیلتِ عمرہ', 'en': 'Virtues of Umrah', 'ar': 'فضل العمرة'},
  'tile_umrah_process': {'ur': 'عمرہ کا طریقہ', 'en': 'How to Perform Umrah', 'ar': 'صفة العمرة'},
  'tile_umrah_fatwa': {'ur': 'عمرہ کے فتاوی', 'en': 'Umrah Rulings', 'ar': 'فتاوى العمرة'},
  'tile_miqat': {'ur': 'میقات', 'en': 'Miqat Points', 'ar': 'المواقيت'},
  'tile_guide_video': {'ur': 'ویڈیو رہنمائی', 'en': 'Video Guides', 'ar': 'فيديوهات إرشادية'},
  'tile_prayer': {'ur': 'نماز کے اوقات', 'en': 'Prayer Times', 'ar': 'مواقيت الصلاة'},
  'tile_qibla': {'ur': 'قبلہ کمپاس', 'en': 'Qibla Compass', 'ar': 'بوصلة القبلة'},
  'tile_currency': {'ur': 'کرنسی کنورٹر', 'en': 'Currency Converter', 'ar': 'محول العملات'},
  'tile_duas': {'ur': 'مستند دعائیں', 'en': 'Authentic Duas', 'ar': 'الأدعية المأثورة'},
  'tile_holy': {'ur': 'مقدس مقامات', 'en': 'Holy Places', 'ar': 'المعالم المقدسة'},
  'tile_emergency': {
    'ur': 'ہنگامی ہیلپ لائن نمبرز',
    'en': 'Emergency Helpline',
    'ar': 'أرقام الطوارئ',
  },
  'tile_hotel': {'ur': 'میرا ہوٹل', 'en': 'My Hotel', 'ar': 'فندقي'},
  'tile_checklist': {'ur': 'سفر کی تیاری', 'en': 'Travel Checklist', 'ar': 'قائمة التجهيز'},
  'tile_live': {'ur': 'لائیو حرم', 'en': 'Live Haram', 'ar': 'بث الحرمين'},
};

/// Returns the text for [key] in the current language (falls back to English, then the key).
String tr(String key) {
  final entry = _strings[key];
  if (entry == null) return key;
  return entry[appLang.value] ?? entry['en'] ?? key;
}
