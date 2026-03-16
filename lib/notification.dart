import 'package:flutter/material.dart';

class notification extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Notification", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionHeader("Current"),
          _buildNotificationItem(
            title: "Carrie Fisher",
            subtitle: "On the way",
            items: "1 items",
            image: "assets/images/image2.png",
            statusColor: Colors.blue,
          ),
          const SizedBox(height: 24),
          _buildSectionHeader("October 2025"),
          _buildNotificationItem(
            title: "The Da vinci Code",
            subtitle: "Delivered",
            items: "1 items",
            image: "assets/images/image3.png",
            statusColor: Colors.green,
          ),
          _buildNotificationItem(
            title: "Carrie Fisher",
            subtitle: "Delivered",
            items: "5 items",
            image: "assets/images/image4.png",
            statusColor: Colors.green,
          ),
          _buildNotificationItem(
            title: "The Waiting",
            subtitle: "Cancelled",
            items: "2 items",
            image: "assets/images/image5.png",
            statusColor: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
      ),
    );
  }

  Widget _buildNotificationItem({
    required String title,
    required String subtitle,
    required String items,
    required String image,
    required Color statusColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              width: 50,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => 
                Container(width: 50, height: 70, color: Colors.grey[200]),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(subtitle, style: TextStyle(color: statusColor, fontWeight: FontWeight.w500, fontSize: 13)),
                    const SizedBox(width: 10),
                    Text(items, style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}