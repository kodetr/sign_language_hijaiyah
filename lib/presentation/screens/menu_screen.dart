import 'package:flutter/material.dart';
import 'package:sign_language_hijaiyah/presentation/widgets/my_horizontal_list.dart';
import 'package:sign_language_hijaiyah/presentation/widgets/my_vertical_list.dart';
import 'package:sign_language_hijaiyah/routes/app_pages.dart';
import 'package:sign_language_hijaiyah/shared/theme.dart';
import 'package:url_launcher/url_launcher.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final Uri _flutterUrl = Uri.parse(
    "https://drive.google.com/file/d/1QYSlPHbcmtIFVdRsJBpIRJqtGQBtlv5R/view",
  );

  Future<void> _launchURL() async {
    if (!await launchUrl(_flutterUrl, mode: LaunchMode.externalApplication)) {
      throw Exception('Tidak dapat membuka link');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGreyColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(left: 20, right: 20),
          physics: const BouncingScrollPhysics(),
          children: [
            const SizedBox(height: 22),
            SizedBox(
              height: 349,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                children: [
                  MyHorizontalList(
                    startColor: 0xFF1976D2,
                    endColor: 0xFF2196F3,
                    courseTitle: 'CREATOR',
                    courseSubTitle: 'Galih Hendro',
                    courseImage: 'assets/img2.png',
                  ),

                  MyHorizontalList(
                    startColor: 0xFF1976D2,
                    endColor: 0xFF2196F3,
                    courseTitle: 'DEVELOPER',
                    courseSubTitle: 'Tanwir',
                    courseImage: 'assets/img1.png',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 34),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bahasa Isyarat Hijaiyah',
                  style: whiteTextStyle.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 25,
                  ),
                ),
                Text(
                  'Deteksi bahasa isyarat hijaiyah mengunakan gambar dan camera secara real-time',
                  style: whiteTextStyle.copyWith(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF9C9A9A),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            ListView(
              shrinkWrap: true,
              children: [
                MyVerticalList(
                  courseImage: 'assets/image.png',
                  courseTitle: 'Deteksi Image',
                  subTitle: 'Deteksi Menggunakan Image',
                  onPress: () {
                    Navigator.pushNamed(context, Routes.IMAGE);
                  },
                ),

                MyVerticalList(
                  courseImage: 'assets/camera.png',
                  courseTitle: 'Deteksi Camera',
                  subTitle: 'Real-time tangkapan camera',
                  onPress: () {
                    Navigator.pushNamed(context, Routes.CAMERA);
                  },
                ),

                MyVerticalList(
                  courseImage: 'assets/evaluasi.png',
                  courseTitle: 'Matrix Evaluasi',
                  subTitle: 'Matrix evaluasi deteksi hijaiyah',
                  onPress: () {
                    _launchURL();
                  },
                ),
                SizedBox(height: 50),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
