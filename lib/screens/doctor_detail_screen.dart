import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'booking_screen.dart';

class DoctorDetailScreen extends StatelessWidget {
  final Map<String, String> doc;

  const DoctorDetailScreen({super.key, required this.doc});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(doc['name']!),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Center(
              child: CircleAvatar(
                radius: 60.r,
                backgroundImage: NetworkImage(doc['image']!),
              ),
            ),
            SizedBox(height: 20.h),
            Text(doc['name']!, style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 10.h),
            Text(doc['spec']!, style: TextStyle(fontSize: 18.sp, color: Colors.grey[600])),
            SizedBox(height: 10.h),
            Text('⭐ ${doc['rating']}', style: TextStyle(fontSize: 16.sp)),
            SizedBox(height: 30.h),
            Text('À propos', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 10.h),
            Text('Docteur expérimenté avec 10+ ans de pratique en ${doc['spec']}.', style: TextStyle(fontSize: 16.sp, color: Colors.grey[600])),
            SizedBox(height: 50.h),
            SizedBox(
              width: double.infinity,
              height: 55.h,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const BookingScreen())),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D8BFF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r))),
                child: Text('Prendre rendez-vous', style: TextStyle(fontSize: 18.sp, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}