import 'package:flutter/material.dart';

class AzkarScreen extends StatefulWidget {
  @override
  _AzkarScreenState createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  // قائمة الأذكار مع نصها والتكرار المطلوب
  final List<Map<String, dynamic>> _azkar = [
    {
      "text": "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ لا إِلَهَ إِلا اللَّهُ وَحْدَهُ لا شَرِيكَ لَهُ.",
      "count": 1,
      "max": 1
    },
    {
      "text": "اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ النُّشُورُ.",
      "count": 1,
      "max": 1
    },
    {
      "text": "سُبْحَانَ اللهِ وَبِحَمْدِهِ.",
      "count": 100,
      "max": 100
    },
    {
      "text": "أَسْتَغْفِرُ اللهَ وَأَتُوبُ إِلَيْهِ.",
      "count": 100,
      "max": 100
    },
    {
      "text": "اللَّهُمَّ صَلِّ وَسَلِّمْ عَلَى نَبِيِّنَا مُحَمَّدٍ.",
      "count": 10,
      "max": 10
    },
    {
  "text": "اللَّهُمَّ إِنَّهَا فِي ذِمَّتِكَ وَحَبْلِ جِوَارِكَ، فَقِهَا فِتْنَةَ الْقَبْرِ، وَعَذَابَ النَّارِ، وَأَنْتَ أَهْلُ الْوَفَاءِ وَالْحَقِّ، فَاغْفِرْ لَهَا وَارْحَمْهَا إِنَّكَ أَنْتَ الْغَفُورُ الرَّحِيمُ.",
  "count": 1,
  "max": 1
},
{
  "text": "اللَّهُمَّ اغْفِرْ لِحَيِّنَا وَمَيِّتِنَا، وَشَاهِدِنَا وَغَائِبِنَا، وَصَغِيرِنَا وَكَبِيرِنَا، وَذَكَرِنَا وَأُنْثَانَا.",
  "count": 1,
  "max": 1
},
{
  "text": "اللَّهُمَّ عَبْدَتُكَ وَابْنَةُ أَمَتِكَ احْتَاجَتْ إِلَى رَحْمَتِكَ، وَأَنْتَ غَنِيٌّ عَنْ عَذَابِهَا، إِنْ كَانَتْ مُحْسِنَةً فَزِدْ فِي إِحْسَانِهَا، وَإِنْ كَانَتْ مُسِيئَةً فَتَجَاوَزْ عَنْهَا.",
  "count": 1,
  "max": 1
},
{
  "text": "اللَّهُمَّ اجْعَلْ قَبْرَهَا رَوْضَةً مِنْ رِيَاضِ الْجَنَّةِ، وَلا تَجْعَلْهُ حُفْرَةً مِنْ حُفَرِ النِّيرَانِ.",
  "count": 1,
  "max": 1
},
{
  "text": "اللَّهُمَّ أَنزلْهَا مَنزلاً مُبَارَكًا، وَأَنْتَ خَيْرُ الْمُنْزِلِينَ، اللَّهُمَّ أَنْزِلْهَا مَنَازِلَ الصِّدِّيقِينَ وَالشُّهَدَاءِ وَالصَّالِحِينَ وَحَسُنَ أُولَئِكَ رَفِيقًا.",
  "count": 1,
  "max": 1
}
  ];

  // الألوان الموحدة للتطبيق العصري
  static const Color primaryColor = Color(0xFF0F5A49); // الأخضر الإسلامي العميق
  static const Color backgroundColor = Color(0xFFF6F8F5); // الخلفية الفاتحة المريحة

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'الأذكار اليومية',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 0,
        // سهم العودة شفاف ومناسب للتصميم الجديد
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: _azkar.length,
          itemBuilder: (context, index) {
            final zikr = _azkar[index];
            final bool isFinished = zikr['count'] == 0;
            // حساب نسبة التقدم للمؤشر الخطي
            final double progress = zikr['max'] > 0 ? (zikr['count'] / zikr['max']) : 0.0;

            return AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: isFinished ? 0.6 : 1.0, // تقليل شفافية الكارد خفيفاً عند الانتهاء لتمييزه
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: isFinished ? Colors.white.withOpacity(0.8) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                  border: isFinished 
                      ? Border.all(color: Colors.teal.withOpacity(0.2), width: 1.5)
                      : null,
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    // عند النقر على أي مكان في الكارد يتم الخصم من العداد مباشرة
                    onTap: isFinished
                        ? null
                        : () {
                            setState(() {
                              _azkar[index]['count']--;
                            });
                          },
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // نص الذكر المريح والواضح بالقراءة
                          Text(
                            zikr['text'],
                            style: TextStyle(
                              fontSize: 17,
                              height: 1.7,
                              fontWeight: FontWeight.w600,
                              color: isFinished ? Colors.black54 : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 20),
                          
                          // شريط التحكم السفلي (العداد ومؤشر التقدم الخطي المودرن)
                          Row(
                            children: [
                              // مؤشر التقدم الخطي الناعم
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: LinearProgressIndicator(
                                    value: progress,
                                    backgroundColor: primaryColor.withOpacity(0.1),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      isFinished ? Colors.grey : primaryColor,
                                    ),
                                    minHeight: 6,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 20),
                              
                              // دائرة العداد العصرية
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isFinished 
                                      ? Colors.grey.shade200 
                                      : primaryColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      isFinished ? 'تم' : '${zikr['count']}',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: isFinished ? Colors.grey.shade600 : primaryColor,
                                      ),
                                    ),
                                    if (!isFinished) ...[
                                      Text(
                                        ' / ${zikr['max']}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: primaryColor.withOpacity(0.6),
                                        ),
                                      ),
                                    ]
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}