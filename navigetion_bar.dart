import 'package:flutter/material.dart';
import 'package:flutter_widgets/Controlar/app_controller.dart';
import 'package:flutter_widgets/Screens/Widgets/images_screen.dart';
import 'package:get/get.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});
  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  final AppController controller = Get.put(AppController());
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: _selectedIndex == 0
          ? _buildHome()
          : Center(child: Text('Tab: $_selectedIndex')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF7B42FF),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            label: 'Calculator',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: 'Notification',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHome() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mentor Assist',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildLiveBox(),
            const SizedBox(height: 20),
            ImageSlider(),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Quick Access',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'See all',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 15),
            _buildGridView(),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveBox() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF7B42FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Live',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Hello designer, how are you today...',
              style: TextStyle(color: Colors.grey, fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridView() {
    final AppController controller = Get.find();
    final List<Map<String, dynamic>> items = [
      {
        'title': 'Payment\nReminder',
        'icon': Icons.credit_card,
        'color': const Color(0xFF7B42FF),
      },
      {
        'title': 'To Do List\nPlanner',
        'icon': Icons.checklist,
        'color': Colors.white,
      },
      {
        'title': 'Simple\nCalculator',
        'icon': Icons.calculate,
        'color': Colors.white,
      },
      {
        'title': 'Target Box\nProducts',
        'icon': Icons.podcasts,
        'color': Colors.white,
      },
      {
        'title': 'Career\nUpdates',
        'icon': Icons.checklist,
        'color': Colors.white,
      },
      {
        'title': 'Add Mentor\nAssist Post',
        'icon': Icons.checklist,
        'color': Colors.white,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        bool isPrimary = index == 0;
        return Container(
          decoration: BoxDecoration(
            color: isPrimary
                ? const Color(0xFF7B42FF)
                : const Color(0xFFF2F2F2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  items[index]['icon'],
                  color: isPrimary ? const Color(0xFF7B42FF) : Colors.black54,
                  size: 22,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                items[index]['title'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isPrimary ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
