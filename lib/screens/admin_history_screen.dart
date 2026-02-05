import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/price_data.dart';
import '../services/data_service.dart';
import '../utils/constants.dart';

class AdminHistoryScreen extends StatelessWidget {
  const AdminHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dataService = Provider.of<DataService>(context, listen: false);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Manage Prices"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      // Use StreamBuilder instead of FutureBuilder to listen to real-time changes
      body: StreamBuilder<List<PriceData>>(
        stream: dataService.getAllPricesStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: AppColors.primaryGold));
          }

          final data = snapshot.data ?? [];
          if (data.isEmpty) {
            return const Center(
                child: Text("No records found",
                    style: TextStyle(color: Colors.white)));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
              return Dismissible(
                key: Key(item.id ?? item.timestamp.toString()),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                confirmDismiss: (direction) async {
                  return await _showDeleteConfirmation(context, item);
                },
                onDismissed: (direction) async {
                  if (item.id != null) {
                    await dataService.deletePrice(item.id!);
                  }
                },
                child: Card(
                  color: AppColors.surface,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(
                        DateFormat('MMM dd, yyyy - hh:mm a')
                            .format(item.timestamp),
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            "22K: ₹${item.gold22kPer10g} | Silver: ₹${item.silverPerKg}",
                            style: const TextStyle(color: Colors.grey)),
                        Text("Updated by: ${item.updatedBy}",
                            style: const TextStyle(
                                color: Colors.white30, fontSize: 10)),
                      ],
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () async {
                        final confirm =
                            await _showDeleteConfirmation(context, item);
                        if (confirm == true && item.id != null) {
                          await dataService.deletePrice(item.id!);
                          // No need to manually refresh or navigate; StreamBuilder handles it.
                        }
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<bool?> _showDeleteConfirmation(BuildContext context, PriceData item) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete Entry?"),
        content: Text(
            "Delete prices for ${DateFormat('MMM dd').format(item.timestamp)}?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text("Cancel")),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text("Delete", style: TextStyle(color: Colors.red))),
        ],
      ),
    );
  }
}
