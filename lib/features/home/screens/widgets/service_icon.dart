import 'package:flutter/material.dart';

class ServiceIcon extends StatelessWidget {
  final String iconAssetPath;
  final String label;
  final VoidCallback onTap;

  const ServiceIcon({
    super.key,
    required this.iconAssetPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30, // ডিজাইন অনুযায়ী সাইজ
              backgroundColor: const Color(0xFFF0F8FF), // হালকা নীল ব্যাকগ্রাউন্ড
              child: Image.asset(
                iconAssetPath,
                height: 35,
                width: 35,
                // যদি ইমেজ লোড না হয়, তাহলে একটি Placeholder আইকন দেখাবে
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.miscellaneous_services, size: 30, color: Colors.grey);
                },
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}