import 'package:flutter/material.dart';
import '../widgets.dart';

class History extends StatelessWidget {
  const History({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        itemBuilder: (ctx, i) {
          bool isIn = i % 2 == 0;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surfaceColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
            child: Row(
              children: [
                Icon(isIn ? Icons.arrow_downward : Icons.arrow_upward, color: isIn ? Colors.green : Colors.orange),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Dell Monitor', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('May 6 • 10:30 AM', style: TextStyle(color: textGrey, fontSize: 12)),
                    ],
                  ),
                ),
                Text(isIn ? '+15' : '-2', style: TextStyle(color: isIn ? Colors.green : Colors.orange, fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
          );
        },
      ),
    );
  }
}
