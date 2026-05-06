import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets.dart';
import '../provider.dart';
import 'package:intl/intl.dart';

class History extends StatelessWidget {
  const History({super.key});

  @override
  Widget build(BuildContext context) {
    final history = context.watch<InventoryProvider>().history;

    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: history.isEmpty 
        ? const Center(child: Text('No history yet.', style: TextStyle(color: textGrey)))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: history.length,
            itemBuilder: (ctx, i) {
              final h = history[i];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: surfaceColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
                child: Row(
                  children: [
                    Icon(h.isStockIn ? Icons.arrow_downward : Icons.arrow_upward, color: h.isStockIn ? Colors.green : Colors.orange),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(h.productName, style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text(DateFormat('MMM d • h:mm a').format(h.date), style: const TextStyle(color: textGrey, fontSize: 12)),
                          if (h.notes.isNotEmpty) Text(h.notes, style: const TextStyle(color: textGrey, fontSize: 12, fontStyle: FontStyle.italic)),
                        ],
                      ),
                    ),
                    Text(h.isStockIn ? '+${h.amount}' : '-${h.amount}', style: TextStyle(color: h.isStockIn ? Colors.green : Colors.orange, fontWeight: FontWeight.bold, fontSize: 18)),
                  ],
                ),
              );
            },
          ),
    );
  }
}
