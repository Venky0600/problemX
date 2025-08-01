import 'package:flutter/material.dart';

class ProfilePostCard extends StatelessWidget {
  final Map<String, dynamic> post;

  const ProfilePostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/image1.png'),
                  radius: 18,
                ),
                const SizedBox(width: 8),
                Text(post['author'], style: const TextStyle(fontWeight: FontWeight.bold)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(post['category'], style: const TextStyle(fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Text(post['title'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),

            Text(post['description']),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              children: post['tags']
                  .map<Widget>((tag) => Chip(label: Text(tag)))
                  .toList(),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Icon(Icons.favorite_border, size: 18),
                const SizedBox(width: 4),
                Text(post['likes'].toString()),
                const SizedBox(width: 16),
                Icon(Icons.mode_comment_outlined, size: 18),
                const SizedBox(width: 4),
                Text(post['comments'].toString()),
              ],
            )
          ],
        ),
      ),
    );
  }
}
