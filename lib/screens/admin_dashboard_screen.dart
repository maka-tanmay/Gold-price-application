import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/price_data.dart';
import '../services/data_service.dart';
import '../utils/constants.dart';
import 'admin_history_screen.dart';
import 'send_notification_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _gold22kController = TextEditingController();
  final _gold24kController = TextEditingController();
  final _gold18kController = TextEditingController();
  final _silverKgController = TextEditingController();
  final _silverGramController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadCurrentPrices();
  }

  Future<void> _loadCurrentPrices() async {
    // This is a one-time fetch to populate fields, but we can stream it too.
    // simpler to just wait for the user to type new ones or fetch latest.
    // For now, let's leave them empty or fetch if possible.
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primaryGold,
              onPrimary: Colors.black,
              surface: AppColors.surface,
              onSurface: Colors.white,
            ),
            dialogBackgroundColor: AppColors.background,
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        // Keep current time, just change date
        final now = DateTime.now();
        _selectedDate = DateTime(
            picked.year, picked.month, picked.day, now.hour, now.minute);
      });
    }
  }

  Future<void> _updatePrices() async {
    if (!_formKey.currentState!.validate()) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm Update"),
        content: const Text("Are you sure you want to publish these prices?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel")),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Publish")),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => _isLoading = true);

    try {
      final data = PriceData(
        gold22kPer10g: double.parse(_gold22kController.text),
        gold24kPer10g: double.parse(_gold24kController.text),
        gold18kPer10g: double.parse(_gold18kController.text),
        silverPerKg: double.parse(_silverKgController.text),
        silverPerGram: double.parse(_silverGramController.text),
        timestamp: _selectedDate,
        updatedBy:
            Provider.of<DataService>(context, listen: false).currentUser.email,
      );

      await Provider.of<DataService>(context, listen: false).addPrice(data);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Prices updated successfully!")),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${e.toString()}")),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Update Prices"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active),
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const SendNotificationScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const AdminHistoryScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Provider.of<DataService>(context, listen: false).signOut();
              if (mounted) Navigator.pop(context);
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildDateSelector(),
              const SizedBox(height: 16),
              _buildInput("Gold 24K (per 10g)", _gold24kController),
              _buildInput("Gold 22K (per 10g)", _gold22kController),
              _buildInput("Gold 18K (per 10g)", _gold18kController),
              _buildInput("Silver (per kg)", _silverKgController),
              _buildInput("Silver (per gram)", _silverGramController),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGold,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: _isLoading ? null : _updatePrices,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.black)
                    : const Text("Publish New Prices",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey),
          border: const OutlineInputBorder(),
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey)),
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primaryGold)),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return "Required";
          if (double.tryParse(value) == null) return "Invalid number";
          return null;
        },
      ),
    );
  }

  Widget _buildDateSelector() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.calendar_today, color: AppColors.primaryGold),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Date",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                  Text(
                    DateFormat('MMM dd, yyyy').format(_selectedDate),
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          TextButton(
            onPressed: _pickDate,
            child: const Text("Change",
                style: TextStyle(color: AppColors.primaryGold)),
          ),
        ],
      ),
    );
  }
}
