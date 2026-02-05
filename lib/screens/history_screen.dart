import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/price_data.dart';
import '../services/data_service.dart';
import '../utils/constants.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  int _selectedDays = 7;

  @override
  Widget build(BuildContext context) {
    final dataService = Provider.of<DataService>(context, listen: false);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Price History"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<PriceData>>(
        future: dataService.getHistoricalPrices(days: _selectedDays),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: AppColors.primaryGold));
          }
          if (snapshot.hasError) {
            return const Center(
                child: Text("Error loading data",
                    style: TextStyle(color: Colors.white)));
          }

          final data = snapshot.data ?? [];
          if (data.isEmpty) {
            return const Center(
                child: Text("No history available",
                    style: TextStyle(color: Colors.white)));
          }

          // Sort by date for the chart
          data.sort((a, b) => a.timestamp.compareTo(b.timestamp));

          return Column(
            children: [
              _buildFilterButtons(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(show: false),
                      titlesData: FlTitlesData(show: false),
                      borderData: FlBorderData(
                          show: true, border: Border.all(color: Colors.grey)),
                      lineBarsData: [
                        _buildLineChartBarData(data, (d) => d.gold24kPer10g,
                            AppColors.primaryGold),
                        _buildLineChartBarData(data, (d) => d.silverPerKg,
                            AppColors.primarySilver),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final item =
                        data[data.length - 1 - index]; // Reverse for list
                    return ListTile(
                      title: Text(
                          DateFormat('MMM dd, yyyy').format(item.timestamp),
                          style: const TextStyle(color: Colors.white)),
                      subtitle: Text("Gold (10g): ₹${item.gold24kPer10g}",
                          style: const TextStyle(color: Colors.grey)),
                      trailing: Text("Silver (1kg): ₹${item.silverPerKg}",
                          style: const TextStyle(color: Colors.grey)),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  LineChartBarData _buildLineChartBarData(
      List<PriceData> data, double Function(PriceData) selector, Color color) {
    return LineChartBarData(
      spots: data.asMap().entries.map((e) {
        return FlSpot(e.key.toDouble(), selector(e.value));
      }).toList(),
      isCurved: true,
      color: color,
      dotData: FlDotData(show: false),
      belowBarData: BarAreaData(show: false),
    );
  }

  Widget _buildFilterButtons() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [7, 30, 90].map((days) {
          final isSelected = _selectedDays == days;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text("$days Days"),
              selected: isSelected,
              selectedColor: AppColors.primaryGold,
              backgroundColor: AppColors.surface,
              labelStyle:
                  TextStyle(color: isSelected ? Colors.black : Colors.white),
              onSelected: (selected) {
                if (selected) setState(() => _selectedDays = days);
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
