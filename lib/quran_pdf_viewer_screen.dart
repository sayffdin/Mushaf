import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';

class QuranPdfViewerScreen extends StatefulWidget {
  final int initialPage;
  final String surahName;

  const QuranPdfViewerScreen({
    Key? key,
    required this.initialPage,
    required this.surahName,
  }) : super(key: key);

  @override
  State<QuranPdfViewerScreen> createState() => _QuranPdfViewerScreenState();
}

class _QuranPdfViewerScreenState extends State<QuranPdfViewerScreen> {
  String? localPath;
  bool isLoading = true;
  String? errorMessage;

  late int currentPageNumber;
  late String currentSurahName;

  final Map<int, String> surahStartPages = {
    1: 'الفاتحة',
    2: 'البقرة',
    50: 'آل عمران',
    77: 'النساء',
    106: 'المائدة',
    128: 'الأنعام',
    151: 'الأعراف',
    177: 'الأنفال',
    187: 'التوبة',
    208: 'يونس',
    221: 'هود',
    235: 'يوسف',
    249: 'الرعد',
    255: 'إبراهيم',
    262: 'الحجر',
    267: 'النحل',
    282: 'الإسراء',
    293: 'الكهف',
    305: 'مريم',
    312: 'طه',
    322: 'الأنبياء',
    332: 'الحج',
    342: 'المؤمنون',
    350: 'النور',
    359: 'الفرقان',
    367: 'الشعراء',
    377: 'النمل',
    385: 'القصص',
    396: 'العنكبوت',
    404: 'الروم',
    411: 'لقمان',
    415: 'السجدة',
    418: 'الأحزاب',
    428: 'سبأ',
    434: 'فاطر',
    440: 'يس',
    446: 'الصافات',
    453: 'ص',
    458: 'الزمر',
    467: 'غافر',
    477: 'فصلت',
    483: 'الشورى',
    489: 'الزخرف',
    496: 'الدخان',
    499: 'الجاثية',
    502: 'الأحقاف',
    507: 'محمد',
    511: 'الفتح',
    515: 'الحجرات',
    518: 'ق',
    520: 'الذاريات',
    523: 'الطور',
    526: 'النجم',
    528: 'القمر',
    531: 'الرحمن',
    534: 'الواقعة',
    537: 'الحديد',
    542: 'المجادلة',
    545: 'الحشر',
    549: 'الممتحنة',
    553: 'الصف',
    554: 'الجمعة',
    556: 'المنافقون',
    558: 'التغابن',
    560: 'الطلاق',
    562: 'التحريم',
    564: 'الملك',
    566: 'القلم',
    568: 'الحاقة',
    570: 'المعارج',
    572: 'نوح',
    574: 'الجن',
    576: 'المزمل',
    578: 'المدثر',
    580: 'القيامة',
    582: 'الإنسان',
    584: 'المرسلات',
    585: 'النبأ',
    586: 'النازعات',
    587: 'عبس',
    589: 'التكوير',
    590: 'الانفطار',
    591: 'المطففين',
    593: 'الانشقاق',
    594: 'البروج',
    595: 'الطارق',
    596: 'الأعلى',
    597: 'الغاشية',
    598: 'الفجر',
    599: 'البلد',
    600: 'الشمس',
    601: 'الليل',
    602: 'الضحى والشرح',
    603: 'التين والعلق',
    604: 'القدر إلى الناس',
  };

  @override
  void initState() {
    super.initState();
    currentPageNumber = widget.initialPage;
    currentSurahName = widget.surahName;
    _loadPdfFromAssets();
  }

  String _getSurahNameForPage(int page) {
    String foundSurah = widget.surahName;
    int maxStartPage = -1;

    surahStartPages.forEach((startPage, name) {
      if (page >= startPage && startPage > maxStartPage) {
        maxStartPage = startPage;
        foundSurah = name;
      }
    });

    return foundSurah;
  }

  Future<void> _loadPdfFromAssets() async {
    try {
      final byteData = await rootBundle.load('assets/quran.pdf');
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/quran.pdf');

      await file.writeAsBytes(
        byteData.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes),
        flush: true,
      );

      if (mounted) {
        setState(() {
          localPath = file.path;
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('خطأ أثناء تحميل ملف الـ PDF: $e');
      if (mounted) {
        setState(() {
          isLoading = false;
          errorMessage = 'تعذر تحميل الملف، تأكد من وجود assets/quran.pdf';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF0F5A49);

    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E), // خلفية رمادية داكنة لإبراز الظل
      body: Stack(
        children: [
          if (isLoading)
            const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: primaryColor),
                  SizedBox(height: 16),
                  Text(
                    'جاري فتح المصحف...',
                    style: TextStyle(fontFamily: 'Cairo', color: Colors.white),
                  ),
                ],
              ),
            )
          else if (errorMessage != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 16, fontFamily: 'Cairo'),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            // 🖼️ غلاف الحاوية إضافة الظل الأسود الناعم تحت الصفحة
            SafeArea(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4.0),
                    boxShadow: [
                      // 🌖 خط الظل الخفيف تحت وأسفل حواف الصفحة
                      BoxShadow(
                        color: Colors.black.withOpacity(0.35),
                        blurRadius: 10,
                        spreadRadius: 1,
                        offset: const Offset(0, 4), // مسافة إزاحة الظل للأسفل
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4.0),
                    child: PDFView(
                      filePath: localPath,
                      defaultPage: widget.initialPage > 0 ? widget.initialPage - 1 : 0,
                      enableSwipe: true,
                      swipeHorizontal: false,
                      autoSpacing: false,
                      pageFling: true,
                      pageSnap: true,
                      fitPolicy: FitPolicy.BOTH,
                      onPageChanged: (int? page, int? total) {
                        if (page != null) {
                          final newPageNumber = page + 1;
                          setState(() {
                            currentPageNumber = newPageNumber;
                            currentSurahName = _getSurahNameForPage(newPageNumber);
                          });
                        }
                      },
                    ),
                  ),
                ),
              ),
            ),

          // 2. الشريط العلوي العائم
          if (!isLoading && errorMessage == null)
            Positioned(
              top: 40,
              right: 20,
              left: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ClipOval(
                    child: Material(
                      color: Colors.black.withOpacity(0.5),
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        child: const Padding(
                          padding: EdgeInsets.all(10.0),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'سورة $currentSurahName • صفحة $currentPageNumber',
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}