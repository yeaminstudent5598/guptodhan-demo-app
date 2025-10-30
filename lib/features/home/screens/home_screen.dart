import 'package:flutter/material.dart';
import 'package:multi_vendor_app/features/home/screens/login_screen.dart';
import 'package:multi_vendor_app/features/home/screens/widgets/service_icon.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; 

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 1) {
      // TODO: Category Tapped
      // print('Category Tapped');
    } else if (index == 4) {
      // 'Sign in' (index 4) বাটনে ক্লিক করলে Login Screen-এ যাবে
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  // সার্ভিস আইকনগুলোর ডেটা
  // আপনার 'assets/icons/' ফোল্ডারের ফাইলের নাম অনুযায়ী 'icon' পাথ পরিবর্তন করুন
  final List<Map<String, String>> services = [
    {'icon': 'assets/icons/ac_service.png', 'label': 'AC Services'},
    {'icon': 'assets/icons/appliance_repair.png', 'label': 'Appliance Repair'},
    {'icon': 'assets/icons/cleaning.png', 'label': 'Cleaning Services'},
    {'icon': 'assets/icons/shifting.png', 'label': 'Shifting Services'},
    {'icon': 'assets/icons/car_rental.png', 'label': 'Car Rental'},
    {'icon': 'assets/icons/washing_machine.png', 'label': 'Washing Machine...'},
    {'icon': 'assets/icons/pipe_cleaning.png', 'label': 'Tank & Pipe Cleaning'},
    {'icon': 'assets/icons/commercial_shifting.png', 'label': 'Commercial Shifting'},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // --- ১. AppBar ---
      appBar: AppBar(
        backgroundColor: Colors.blue, 
        elevation: 0,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              hintText: 'Search...',
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            // TODO: Drawer খুলুন
          },
        ),
      ),

      // --- ২. Body ---
      body: SingleChildScrollView(
        child: Column(
          children: [
            
            // --- ব্যানার সেকশন ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Image.asset(
                  'assets/images/banner_1.png', // আপনার ব্যানার
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 150,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: const Center(child: Text('Banner Image Not Found')),
                  ),
                ),
              ),
            ),

            // --- সার্ভিস গ্রিড সেকশন ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 8, // মোট ৮টি আইটেম
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // প্রতি লাইনে ৪টি
                  childAspectRatio: 0.85, 
                  crossAxisSpacing: 8, 
                  mainAxisSpacing: 12, 
                ),
                itemBuilder: (context, index) {
                  final service = services[index];
                  return ServiceIcon(
                    iconAssetPath: service['icon']!,
                    label: service['label']!,
                    onTap: () {
                      print('${service['label']} Tapped!');
                    },
                  );
                },
              ),
            ),
            
            const SizedBox(height: 16),

            // --- দ্বিতীয় ব্যানার সেকশন ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Image.asset(
                  'assets/images/banner_1.png', // একই বা অন্য ব্যানার
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 150,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: const Center(child: Text('Banner Image Not Found')),
                  ),
                ),
              ),
            ),
            
            // পরবর্তী ধাপে এখানে "Flash Sale" সেকশন যোগ হবে
            const SizedBox(height: 100), 

          ],
        ),
      ),

      // --- ৩. Bottom Navigation Bar ---
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Sign in',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue, 
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        elevation: 5,
      ),
    );
  }
}