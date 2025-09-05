import 'dart:io';
import 'package:flutter/material.dart';

class ActivityDetailScreen extends StatelessWidget {
  final String title;
  final String description;
  final String type;
  final String date;
  final String location;
  final String imageUrl;

  const ActivityDetailScreen({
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

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ส่วนแสดงรูปภาพ (จาก URL หรือไฟล์ในเครื่อง)
            if (isUrl)
              Image.network(
                imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox(
                  height: 250,
                  child: Center(child: Text('ไม่สามารถโหลดรูปภาพได้')),
                ),
              )
            else if (imageUrl.isNotEmpty)
              Image.file(
                File(imageUrl),
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox(
                  height: 250,
                  child: Center(child: Text('ไม่สามารถแสดงไฟล์รูปภาพได้')),
                ),
              )
            else
              const SizedBox.shrink(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailRow(Icons.calendar_today, 'วันที่และเวลา:', date, context),
                  _buildDetailRow(Icons.location_on, 'สถานที่:', location, context),
                  _buildDetailRow(Icons.category, 'ประเภท:', type, context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 4),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}