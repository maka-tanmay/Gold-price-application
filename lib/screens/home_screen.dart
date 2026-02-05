import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/price_data.dart';
import '../services/data_service.dart';
import '../utils/constants.dart';
import '../widgets/price_card.dart';
import 'admin_login_screen.dart';
import 'history_screen.dart'; // We will create this next

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _launchWhatsApp() async {
    const phoneNumber = "919876543210"; // REPLACE WITH ACTUAL NUMBER
    const message =
        "Hi, I saw your gold prices on the app. I need help. Can you contact me?";
    final url = Uri.parse(
        "https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> _launchMaps() async {
    final url = Uri.parse(
        "https://www.google.com/maps/search/?api=1&query=Tammewar+Jewellers+Degloor");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> _launchCatalogue() async {
    // TODO: Replace with the actual catalogue link provided by the user
    final url = Uri.parse("https://www.tammewarjewellers.com/catalogue");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dataService = Provider.of<DataService>(context, listen: false);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Tammewar Jewellers', style: AppTextStyles.header),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.admin_panel_settings,
                color: AppColors.primaryGold),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AdminLoginScreen()));
            },
          ),
        ],
      ),
      body: StreamBuilder<List<PriceData>>(
        stream: dataService.getLatestTwoPrices(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: AppColors.primaryGold));
          }

          final prices = snapshot.data ?? [];
          if (prices.isEmpty) {
            return const Center(
                child: Text('No price data available.',
                    style: TextStyle(color: Colors.white)));
          }

          final currentPrice = prices[0];
          final previousPrice = prices.length > 1 ? prices[1] : null;

          return RefreshIndicator(
            onRefresh: () async {
              await Future.delayed(const Duration(milliseconds: 500));
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  _buildHeader(currentPrice.timestamp),
                  PriceCard(
                    title: "Gold (10 g)",
                    price: currentPrice.gold24kPer10g,
                    previousPrice: previousPrice?.gold24kPer10g,
                    accentColor: AppColors.primaryGold,
                  ),
                  PriceCard(
                    title: "Silver (1 KG)",
                    price: currentPrice.silverPerKg,
                    previousPrice: previousPrice?.silverPerKg,
                    unit: "per kg",
                    accentColor: AppColors.primarySilver,
                  ),
                  const SizedBox(height: 20),
                  _buildActionButtons(context),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(DateTime timestamp) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            "Today's Live Rates",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          const SizedBox(height: 4),
          Text(
            "Last Updated: ${timestamp.toString().split('.')[0]}",
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ActionButton(
            icon: Icons.history,
            label: "History",
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const HistoryScreen())),
          ),
          _ActionButton(
            icon: Icons.message,
            label: "WhatsApp",
            onTap: _launchWhatsApp,
          ),
          _ActionButton(
            icon: Icons.location_on,
            label: "Visit Us",
            onTap: _launchMaps,
          ),
          _ActionButton(
            icon: Icons.menu_book,
            label: "Catalogue",
            onTap: _launchCatalogue,
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryGold, width: 1),
            ),
            child: Icon(icon, color: AppColors.primaryGold),
          ),
          const SizedBox(height: 8),
          Text(label,
              style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}
