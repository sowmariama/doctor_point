import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'login_screen.dart'; 

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Trouvez un docteur facilement',
      'description': 'Consultez des spécialistes près de chez vous',
      'image': 'https://www.codester.com/static/uploads/items/000/040/40696/preview/002.jpg', // Image temporaire réelle d'un design similaire
    },
    {
      'title': 'Prenez rendez-vous en ligne',
      'description': 'Choisissez la date et l’heure qui vous conviennent',
      'image': 'https://www.codester.com/static/uploads/items/000/040/40696/preview/001.jpg',
    },
    {
      'title': 'Consultez par chat ou vidéo',
      'description': 'Messagerie instantanée, appel vocal ou visioconférence',
      'image': 'https://camo.githubusercontent.com/d962fcf187703fcd3c5555b54aa8d554436175d6/68747470733a2f2f692e696d6775722e636f6d2f6562664a4364742e6a7067',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingData.length,
                onPageChanged: (int page) => setState(() => _currentPage = page),
                itemBuilder: (context, index) {
                  return OnboardingPage(data: onboardingData[index]);
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(onboardingData.length, (index) => _buildDot(index)),
            ),
            SizedBox(height: 40.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: ElevatedButton(
                onPressed: () {
                  if (_currentPage == onboardingData.length - 1) {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                  } else {
                    _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50.h),
                  backgroundColor: const Color(0xFF0D8BFF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
                ),
                child: Text(
                  _currentPage == onboardingData.length - 1 ? 'Commencer' : 'Suivant',
                  style: TextStyle(fontSize: 18.sp, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: 5.w),
      height: 10.h,
      width: _currentPage == index ? 30.w : 10.w,
      decoration: BoxDecoration(
        color: _currentPage == index ? const Color(0xFF0D8BFF) : Colors.grey,
        borderRadius: BorderRadius.circular(5.r),
      ),
    );
  }
}

// Composant réutilisable pour chaque page onboarding (on le mettra dans widgets/ plus tard)
class OnboardingPage extends StatelessWidget {
  final Map<String, String> data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            data['image']!,
            height: 300.h,
            fit: BoxFit.contain,
            loadingBuilder: (context, child, progress) => progress == null ? child : const CircularProgressIndicator(),
          ),
          SizedBox(height: 40.h),
          Text(data['title']!, style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          SizedBox(height: 20.h),
          Text(data['description']!, style: TextStyle(fontSize: 16.sp, color: Colors.grey), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}