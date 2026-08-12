import 'package:flutter/material.dart';
import 'home_screen.dart'; // تأكد من مطابقة مسار ملف الـ HomeScreen لديك

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // الألوان الموحدة للهوية البصرية للتطبيق
    const Color primaryColor = Color(0xFF0F5A49); // الأخضر الإسلامي الفاخر
    const Color backgroundColor = Color(0xFFF6F8F5); // الخلفية الفاتحة المريحة

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // مساحة علوية فارغة لموازنة العناصر بصرياً
              const SizedBox(height: 20),

              // القسم الأوسط: الشعار وعنوان التطبيق
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // هالة دائرية حول أيقونة التطبيق الكبيرة
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.auto_stories_rounded, // أيقونة كتاب/مصحف مودرن
                      color: primaryColor,
                      size: 80,
                    ),
                  ),
                  const SizedBox(height: 28),
                  
                  // اسم التطبيق الفخم
                  const Text(
                  ' مصحف',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                      fontFamily: 'Cairo', // سيعطي مظهراً رائعاً إذا كان مفعلاً
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // وصف فرعي ناعم
                  Text(
                    'قرآن كريم • أذكار • سبحة إلكترونية',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),

              // القسم السفلي: زر البداية + التوقيع البرمجي
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // زر البدء العصري العريض
                  Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        // الانتقال لشاشة الـ eScreen واستبدال شاشة البداية بها
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                        );
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'ابدأ الآن',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // الحقوق والتوقيع البرمجي الخاص بك بخط صغير وراقٍ
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    
                      const SizedBox(width: 6),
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}