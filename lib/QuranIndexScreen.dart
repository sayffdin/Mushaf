import 'package:flutter/material.dart';
import 'quran_pdf_viewer_screen.dart'; // استيراد شاشة عرض الـ PDF المحمية

class QuranIndexScreen extends StatelessWidget {
  // 📖 قائمة كافة سور القرآن الكريم (114 سورة) مع أرقام الصفحات
  final List<Map<String, dynamic>> surahs = const 
[
  {'name': 'الفاتحة', 'page': 7},
  {'name': 'البقرة', 'page': 8},
  {'name': 'آل عمران', 'page': 56},
  {'name': 'النساء', 'page': 82},
  {'name': 'المائدة', 'page': 112},
  {'name': 'الأنعام', 'page': 134},
  {'name': 'الأعراف', 'page': 157},
  {'name': 'الأنفال', 'page': 183},
  {'name': 'التوبة', 'page': 193},
  {'name': 'يونس', 'page': 214},
  {'name': 'هود', 'page': 227},
  {'name': 'يوسف', 'page': 241},
  {'name': 'الرعد', 'page': 255},
  {'name': 'إبراهيم', 'page': 261},
  {'name': 'الحجر', 'page': 268},
  {'name': 'النحل', 'page': 273},
  {'name': 'الإسراء', 'page': 288},
  {'name': 'الكهف', 'page': 299},
  {'name': 'مريم', 'page': 311},
  {'name': 'طه', 'page': 318},
  {'name': 'الأنبياء', 'page': 328},
  {'name': 'الحج', 'page': 338},
  {'name': 'المؤمنون', 'page': 348},
  {'name': 'النُّور', 'page': 356},
  {'name': 'الفرقان', 'page': 365},
  {'name': 'الشعراء', 'page': 373},
  {'name': 'النَّمل', 'page': 383},
  {'name': 'القصص', 'page': 391},
  {'name': 'العنكبوت', 'page': 402},
  {'name': 'الرُّوم', 'page': 410},
  {'name': 'لقمان', 'page': 417},
  {'name': 'السجدة', 'page': 421},
  {'name': 'الأحزاب', 'page': 424},
  {'name': 'سَبَأ', 'page': 434},
  {'name': 'فاطر', 'page': 440},
  {'name': 'يس', 'page': 446},
  {'name': 'الصافات', 'page': 452},
  {'name': 'ص', 'page': 459},
  {'name': 'الزمر', 'page': 464},
  {'name': 'غافر', 'page': 473},
  {'name': 'فُصِّلت', 'page': 483},
  {'name': 'الشورى', 'page': 489},
  {'name': 'الزخرف', 'page': 495},
  {'name': 'الدُّخان', 'page': 502},
  {'name': 'الجاثية', 'page': 505},
  {'name': 'الأحقاف', 'page': 508},
  {'name': 'محمَّد', 'page': 513},
  {'name': 'الفتح', 'page': 517},
  {'name': 'الحجرات', 'page': 521},
  {'name': 'ق', 'page': 524},
  {'name': 'الذاريات', 'page': 526},
  {'name': 'الطور', 'page': 529},
  {'name': 'النجم', 'page': 532},
  {'name': 'القمر', 'page': 534},
  {'name': 'الرحمن', 'page': 537},
  {'name': 'الواقعة', 'page': 540},
  {'name': 'الحديد', 'page': 543},
  {'name': 'المجادلة', 'page': 548},
  {'name': 'الحشر', 'page': 551},
  {'name': 'الممتحنة', 'page': 555},
  {'name': 'الصف', 'page': 557},
  {'name': 'الجمعة', 'page': 559},
  {'name': 'المنافقون', 'page': 560},
  {'name': 'التغابن', 'page': 562},
  {'name': 'الطلاق', 'page': 564},
  {'name': 'التحريم', 'page': 566},
  {'name': 'الملك', 'page': 568},
  {'name': 'القلم', 'page': 570},
  {'name': 'الحاقة', 'page': 572},
  {'name': 'المعارج', 'page': 574},
  {'name': 'نوح', 'page': 576},
  {'name': 'الجن', 'page': 578},
  {'name': 'المزّمّل', 'page': 580},
  {'name': 'المدّثّر', 'page': 581},
  {'name': 'القيامة', 'page': 583},
  {'name': 'الإنسان', 'page': 539},
  {'name': 'المرسلات', 'page': 586},
  {'name': 'النبأ', 'page': 588},
  {'name': 'النازعات', 'page': 589},
  {'name': 'عبس', 'page': 591},
  {'name': 'التكوير', 'page': 592},
  {'name': 'الانفطار', 'page': 593},
  {'name': 'المطفّفين', 'page': 593},
  {'name': 'الانشقاق', 'page': 595},
  {'name': 'البروج', 'page': 596},
  {'name': 'الطارق', 'page': 597},
  {'name': 'الأعلى', 'page': 597},
  {'name': 'الغاشية', 'page': 598},
  {'name': 'الفجر', 'page': 599},
  {'name': 'البلد', 'page': 600},
  {'name': 'الشمس', 'page': 601},
  {'name': 'الليل', 'page': 601},
  {'name': 'الضحى', 'page': 602},
  {'name': 'الشرح', 'page': 602},
  {'name': 'التين', 'page': 603},
  {'name': 'العلق', 'page': 503},
  {'name': 'القدر', 'page': 604},
  {'name': 'البينة', 'page': 604},
  {'name': 'الزلزلة', 'page': 605},
  {'name': 'العاديات', 'page': 605},
  {'name': 'القارعة', 'page': 606},
  {'name': 'التكاثر', 'page': 606},
  {'name': 'العصر', 'page': 607},
  {'name': 'الهمزة', 'page': 607},
  {'name': 'الفيل', 'page': 607},
  {'name': 'قريش', 'page': 608},
  {'name': 'الماعون', 'page': 608},
  {'name': 'الكوثر', 'page': 608},
  {'name': 'الكافرون', 'page': 609},
  {'name': 'النصر', 'page': 609},
  {'name': 'المسد', 'page': 609},
  {'name': 'الإخلاص', 'page': 610},
  {'name': 'الفلق', 'page': 610},
  {'name': 'الناس', 'page': 610},
];


  const QuranIndexScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF0F5A49);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'فهرس سور القرآن الكريم',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold),
        ),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: surahs.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final surah = surahs[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: CircleAvatar(
              backgroundColor: primaryColor.withOpacity(0.1),
              child: Text(
                '${index + 1}',
                style: const TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
              ),
            ),
            title: Text(
              'سورة ${surah['name']}',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'صفحة ${surah['page']}',
                style: const TextStyle(fontSize: 13, color: Colors.black87),
              ),
            ),
  onTap: () {
              // 👈 التوجه لشاشة عرض الـ PDF المحمية داخلياً والانتقال للصفحة المحددة
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuranPdfViewerScreen(
                    initialPage: surah['page'],
                    surahName: surah['name'],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}