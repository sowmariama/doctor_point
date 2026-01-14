import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../services/auth_service.dart';
import 'doctor_detail_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePageContent(),
    const DoctorListPage(),
    const AppointmentsPage(),
    const ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DoctorPoint'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Déconnexion',
            onPressed: () async {
              await AuthService().signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0D8BFF),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Docteurs'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Rdv'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

// Page Accueil (liste docteurs populaires)
class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  final List<Map<String, String>> popularDoctors = const [
    {
      'name': 'Dr. Awa Diop',
      'spec': 'Cardiologue',
      'rating': '4.8',
      'image': 'https://randomuser.me/api/portraits/women/68.jpg',
    },
    {
      'name': 'Dr. Moussa Fall',
      'spec': 'Pédiatre',
      'rating': '4.9',
      'image': 'https://randomuser.me/api/portraits/men/46.jpg',
    },
    {
      'name': 'Dr. Fatou Sow',
      'spec': 'Généraliste',
      'rating': '4.7',
      'image': 'https://randomuser.me/api/portraits/women/44.jpg',
    },
    {
      'name': 'Dr. Cheikh Ndiaye',
      'spec': 'Dermatologue',
      'rating': '4.6',
      'image': 'https://randomuser.me/api/portraits/men/42.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bonjour ! 👋',
            style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10.h),
          Text(
            'Comment allez-vous aujourd\'hui ?',
            style: TextStyle(fontSize: 16.sp, color: Colors.grey[600]),
          ),
          SizedBox(height: 30.h),
          Text(
            'Docteurs populaires',
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20.h),
          Expanded(
            child: ListView.builder(
              itemCount: popularDoctors.length,
              itemBuilder: (context, index) {
                final doc = popularDoctors[index];
                return Card(
                  elevation: 4,
                  margin: EdgeInsets.symmetric(vertical: 10.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(15.w),
                    leading: CircleAvatar(
                      radius: 35.r,
                      backgroundImage: NetworkImage(doc['image']!),
                    ),
                    title: Text(
                      doc['name']!,
                      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(doc['spec']!, style: TextStyle(fontSize: 15.sp)),
                        SizedBox(height: 5.h),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 18),
                            SizedBox(width: 5.w),
                            Text(doc['rating']!, style: TextStyle(fontSize: 15.sp)),
                          ],
                        ),
                      ],
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DoctorDetailScreen(doc: doc),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D8BFF),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                      ),
                      child: Text('Réserver', style: TextStyle(color: Colors.white, fontSize: 14.sp)),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Pages temporaires pour les autres tabs (on les améliorera si tu veux)
class DoctorListPage extends StatelessWidget {
  const DoctorListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Liste complète des docteurs', style: TextStyle(fontSize: 20.sp)));
  }
}

class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Mes rendez-vous', style: TextStyle(fontSize: 20.sp)));
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Mon profil', style: TextStyle(fontSize: 20.sp)));
  }
}