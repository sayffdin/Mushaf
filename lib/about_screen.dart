import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // الألوان الموحدة للتصميم العصري
    const Color primaryColor = Color(0xFF0F5A49); // الأخضر الإسلامي الفاخر
    const Color backgroundColor = Color(0xFFF6F8F5); // الخلفية الفاتحة المريحة

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'حول التطبيق',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. زخرفة أو أيقونة علوية معبرة بدلاً من القلب التقليدي
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.card_giftcard_rounded, // أو Icons.volunteer_activism
                  color: primaryColor,
                  size: 50,
                ),
              ),
              const SizedBox(height: 24),

              // 2. عنوان "صدقة جارية" بتنسيق عصري
              const Text(
                'صدقة جارية',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 24),

              // 3. بطاقة النص الرئيسية (Elegant Translucent Card)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    )
                  ],
                  border: Border.all(color: primaryColor.withOpacity(0.05)),
                ),
                child: const Column(
                  children: [
                    Text(
                    'بسم الله الرحمن الرحيم \nهذا التطبيق عملٌ نرجو به رضا الله تعالى، وقد أُهدي ثوابه ليكون صدقة جارية عن المرحومة بليلة هبة. \n نسأل الله أن يتقبل هذا العمل، وأن يرحمها رحمةً واسعة، ويغفر لها، ويجعل كل نفعٍ يصل من خلال هذا التطبيق في ميزان حسناتها، وأن يجزي كل من ساهم في نشر الخير خير الجزاء.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        height: 1.7,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 20),
                    
                    // فاصل داخلي ناعم جداً
                    Divider(color: Colors.black12, thickness: 1),
                    
                    SizedBox(height: 20),
                    
                    // نص طلب الدعاء
                    Text(
            '  ﴾رَبَّنَا تَقَبَّلْ مِنَّا  إِنَّكَ أَنتَ السَّمِيعُ الْعَلِيمُ﴿',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Colors.black54,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 10),
              
              // 4. تذييل بسيط يعطي طابعاً احترافياً وهادئاً في الأسفل
              Text(
                'جَزَاكُمُ اللَّهُ خَيْرًا',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: primaryColor.withOpacity(0.5),
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 20),
              Text(
                        textAlign: TextAlign.center ,
                        'Developed \n By \n Saif Eddin Rezigue', // يمكنك كتابة اسمك هنا مباشرة بدلاً من العبارة
                        style: TextStyle( 
                          
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          letterSpacing: 0.5,
                        ),
                      ),
            ],
          ),
        ),
      ),
    );
  }
}