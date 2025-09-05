// activity_list_screen.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'activity_detail_screen.dart'; // เพิ่มการนำเข้าไฟล์นี้
import 'add_activity_screen.dart';

class ActivityListScreen extends StatefulWidget {
  const ActivityListScreen({super.key});

  @override
  State<ActivityListScreen> createState() => _ActivityListScreenState();
}

class _ActivityListScreenState extends State<ActivityListScreen> {
  String _selectedCategory = 'ทั้งหมด';

  final List<Map<String, String>> _allActivities = [
    {
      'title': 'สัมมนา AI เพื่อการศึกษา',
      'description': 'เรียนรู้การประยุกต์ใช้ AI ในการพัฒนาการเรียนการสอน',
      'type': 'วิชาการ',
      'date': '20 กรกฎาคม 2567, 09:00 น.',
      'location': 'หอประชุมใหญ่ RMUTR',
      'imageUrl': 'https://www.prompt-expert.co/content/images/size/w1200/2024/05/Untitled.webp',
    },
    {
      'title': 'แข่งขันฟุตบอลเชื่อมความสัมพันธ์',
      'description': 'การแข่งขันฟุตบอลระหว่างคณะต่างๆ เพื่อสร้างความสามัคคี',
      'type': 'กีฬา',
      'date': '25 กรกฎาคม 2567, 16:00 น.',
      'location': 'สนามฟุตบอลกลาง',
      'imageUrl': 'https://www.chula.ac.th/wp-content/uploads/2018/03/trecs-hero-1440x900.jpg',
    },
    {
      'title': 'นัดเล่นเกมส์',
      'description': 'ชมรม CET Robot นักทุกคนมาเล่นเกมส์',
      'type': 'กีฬา',
      'date': '11 กันยายน 2568, 11:00 น.',
      'location': 'IDT',
      'imageUrl': 'https://s.isanook.com/ga/0/ud/190/952803/head.jpg?ip/crop/w670h402/q80/jpg',
    },
    {
      'title': 'ปาร์ตี้ต้อนรับน้องใหม่',
      'description': 'กิจกรรมต้อนรับนักศึกษาใหม่สู่รั้ว RMUTR',
      'type': 'สังคม',
      'date': '10 สิงหาคม 2567, 18:00 น.',
      'location': 'โรงอาหารกลาง',
      'imageUrl': 'https://cms.kapook.com/uploads/tag/39/ID_38460_63809792bb7b2.jpg',
    },
    {
      'title': 'โครงการจิตอาสาทำความสะอาดชุมชน',
      'description': 'ร่วมกันทำความสะอาดและปรับปรุงภูมิทัศน์บริเวณชุมชนใกล้เคียง',
      'type': 'จิตอาสา',
      'date': '1 สิงหาคม 2567, 08:30 น.',
      'location': 'ชุมชนหน้ามหาวิทยาลัย',
      'imageUrl': 'https://www.thaihealth.or.th/data/content/2019/03/47829/cms/newscms_thaihealth_c_bcfmnorstxy1.jpg',
    },
  ];

  List<Map<String, String>> get _filteredActivities {
    if (_selectedCategory == 'ทั้งหมด') {
      return _allActivities;
    } else {
      return _allActivities.where((activity) => activity['type'] == _selectedCategory).toList();
    }
  }

  void _addActivity(Map<String, String> newActivity) {
    setState(() {
      _allActivities.add(newActivity);
    });
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('RMUTR Activities'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Column(
        children: [
          Container(
            height: 80,
            color: Theme.of(context).colorScheme.primary,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildCategoryButton('ทั้งหมด', Icons.grid_view),
                _buildCategoryButton('วิชาการ', Icons.school),
                _buildCategoryButton('กีฬา', Icons.sports_soccer),
                _buildCategoryButton('จิตอาสา', Icons.favorite),
                _buildCategoryButton('สังคม', Icons.group),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredActivities.length,
              itemBuilder: (context, index) {
                final activity = _filteredActivities[index];
                return ActivityCard(
                  title: activity['title']!,
                  description: activity['description']!,
                  type: activity['type']!,
                  date: activity['date']!,
                  location: activity['location']!,
                  imageUrl: activity['imageUrl']!,
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddActivityScreen(onAddActivity: _addActivity),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCategoryButton(String category, IconData icon) {
    final isSelected = _selectedCategory == category;
    return TextButton(
      onPressed: () => _onCategorySelected(category),
      style: TextButton.styleFrom(
        foregroundColor: isSelected ? Colors.white : Colors.white70,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24),
          const SizedBox(height: 4),
          Text(category, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class ActivityCard extends StatelessWidget {
  final String title;
  final String description;
  final String type;
  final String date;
  final String location;
  final String imageUrl;

  const ActivityCard({
    super.key,
    required this.title,
    required this.description,
    required this.type,
    required this.date,
    required this.location,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final isUrl = imageUrl.startsWith('http://') || imageUrl.startsWith('https://');

    Widget imageWidget;
    if (isUrl) {
      imageWidget = Image.network(
        imageUrl,
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          height: 200,
          color: Colors.grey[200],
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.broken_image, size: 50, color: Color.fromARGB(255, 7, 0, 0)),
                SizedBox(height: 8),
                Text('ไม่สามารถโหลดรูปภาพได้'),
              ],
            ),
          ),
        ),
      );
    } else {
      imageWidget = imageUrl.isNotEmpty
          ? Image.file(
              File(imageUrl),
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: Colors.grey[200],
                child: const Center(
                  child: Text('ไม่สามารถแสดงไฟล์รูปภาพได้'),
                ),
              ),
            )
          : Container(
              height: 200,
              color: Colors.grey[200],
              child: const Center(
                child: Text('ไม่มีรูปภาพ'),
              ),
            );
    }

    return Card(
      margin: const EdgeInsets.all(10.0),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: () {
          // เพิ่มโค้ดนี้เพื่อนำทางไปหน้า ActivityDetailScreen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ActivityDetailScreen(
                title: title,
                description: description,
                type: type,
                date: date,
                location: location,
                imageUrl: imageUrl,
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
              child: imageWidget,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(fontSize: 14, color: const Color.fromARGB(255, 7, 7, 7)),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.category, size: 16),
                      const SizedBox(width: 4),
                      Text(type),
                      const SizedBox(width: 16),
                      const Icon(Icons.calendar_today, size: 16),
                      const SizedBox(width: 4),
                      Text(date),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16),
                      const SizedBox(width: 4),
                      Text(location),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}