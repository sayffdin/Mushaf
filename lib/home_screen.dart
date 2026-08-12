import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // 👈 استيراد حزمة فتح الروابط
import 'package:mushaf/tasbeeh_screen.dart';
import 'package:mushaf/about_screen.dart';
import 'package:mushaf/azkar_screen.dart';
import 'package:mushaf/QuranIndexScreen.dart';

class HomeScreen extends StatelessWidget {
  // 🔗 رابط المصحف المباشر المراد فتحه فوراً
  final String quranUrl = 'https://archive.org/embed/WARSHMADINAHE';

  // 🚀 دالة فتح الرابط المباشر في المتصفح
  Future<void> _openQuranUrl() async {
    final Uri uri = Uri.parse(quranUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication, // يفتح الملف في نافذة متصفح مستقلة أو عارض PDF
      );
    } else {
      debugPrint('تعذر فتح الرابط: $quranUrl');
    }
  }

  @override
  Widget build(BuildContext context) {
    // الألوان المعتمدة للتصميم العصري
    const Color primaryColor = Color(0xFF0F5A49); // أخضر إسلامي فاخر عميق
    const Color backgroundColor = Color(0xFFF6F8F5); // خلفية فاتحة ومريحة للعين

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // هيدر علوي ممتد وعصري يحتوي على الآية الكريمة
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.25),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.mosque_outlined,
                      color: Color(0xFFE5BA73), // لون ذهبي هادئ ومتناسق
                      size: 40,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'وَمَا تَفْعَلُوا مِنْ خَيْرٍ يَعْلَمْهُ اللَّهُ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'Cairo',
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // عنوان الشبكة (أقسام التطبيق)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Text(
                  'الأقسام الرئيسية',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),

            // شبكة الأزرار (Grid) العصرية المكونة من عمودين
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid.count(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.15,
                children: [
                  // 📖 بطاقة القرآن الكريم (تفتح الرابط المباشر فوراً)
                  _buildMenuCard(
                  context,
  title: 'القرآن الكريم',
  icon: Icons.menu_book_rounded,
  cardColor: Colors.white,
  iconColor: primaryColor,
  onTap: () {
    Navigator.push(
      context, 
      MaterialPageRoute(builder: (context) => QuranIndexScreen()),
    );
  }, // 👈 استدعاء دالة فتح الرابط
                  ),
                  _buildMenuCard(
                    context,
                    title: 'الأذكار اليومية',
                    icon: Icons.wb_sunny_rounded,
                    cardColor: Colors.white,
                    iconColor: const Color(0xFFE5BA73),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AzkarScreen()));
                    },
                  ),
                  _buildMenuCard(
                    context,
                    title: 'السبحة الإلكترونية',
                    icon: Icons.fingerprint_rounded,
                    cardColor: Colors.white,
                    iconColor: Colors.teal,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => TasbeehScreen()));
                    },
                  ),
                  _buildMenuCard(
                    context,
                    title: 'حول التطبيق',
                    icon: Icons.info_outline_rounded,
                    cardColor: Colors.white,
                    iconColor: Colors.blueGrey,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AboutScreen()));
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ويدجت بناء البطاقات القابلة للضغط بشكل عصري
  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color cardColor,
    required Color iconColor,
    required VoidCallback onTap, // 👈 تغيير هنا ليستقبل أحداث اضغط المرنة
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 28,
                    color: iconColor,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}