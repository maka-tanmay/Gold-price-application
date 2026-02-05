import 'dart:convert';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/price_data.dart';

class DataService {
  static const String _storageKey = 'price_history';
  final _controller = StreamController<List<PriceData>>.broadcast();
  final _historyController = StreamController<List<PriceData>>.broadcast();
  List<PriceData> _cachedPrices = [];
  bool _initialized = false;

  DataService() {
    _loadFromPrefs();
  }

  // Stream of latest prices (Current and Previous for comparison)
  Stream<List<PriceData>> getLatestTwoPrices() {
    if (!_initialized) {
      _loadFromPrefs();
    }
    return _controller.stream;
  }

  Stream<List<PriceData>> getAllPricesStream() {
    if (!_initialized) {
      _loadFromPrefs();
    }
    // Return the stream, but we should also emit the current value immediately if possible
    // Since StreamController doesn't hold value, the _loadFromPrefs will emit soon.
    // If already loaded, we might need to emit manually for this listener, but
    // _historyController is broadcast, so new listener won't get old event.
    // Hack: trigger an emit async so new listener gets it
    if (_initialized) {
      Future.microtask(() => _historyController.add(_cachedPrices));
    }
    return _historyController.stream;
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      _cachedPrices = jsonList.map((e) => PriceData.fromMap(e)).toList();
      // Sort by timestamp desc
      _cachedPrices.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    }
    _initialized = true;
    _emitLatest();
  }

  void _emitLatest() {
    // Top 2 for home screen
    final latest = _cachedPrices.take(2).toList();
    _controller.add(latest);

    // All for history screen
    _historyController.add(_cachedPrices);
  }

  Future<void> addPrice(PriceData data) async {
    // Assign a unique ID
    final id = DateTime.now().millisecondsSinceEpoch.toString();

    // Create new object with ID (since PriceData is immutable)
    final newData = PriceData(
      id: id,
      gold22kPer10g: data.gold22kPer10g,
      gold24kPer10g: data.gold24kPer10g,
      gold18kPer10g: data.gold18kPer10g,
      silverPerKg: data.silverPerKg,
      silverPerGram: data.silverPerGram,
      timestamp: data.timestamp,
      updatedBy: data.updatedBy,
    );

    _cachedPrices.insert(0, newData);
    // Sort again just in case
    _cachedPrices.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    _emitLatest();

    await _saveToPrefs();
  }

  Future<void> deletePrice(String id) async {
    _cachedPrices.removeWhere((p) => p.id == id);
    _emitLatest();
    await _saveToPrefs();
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _cachedPrices.map((e) => e.toMap()).toList();
    await prefs.setString(_storageKey, jsonEncode(jsonList));
  }

  // Get historical prices
  Future<List<PriceData>> getHistoricalPrices({int days = 7}) async {
    if (!_initialized) await _loadFromPrefs();

    final now = DateTime.now();
    final start = now.subtract(Duration(days: days));

    return _cachedPrices.where((p) => p.timestamp.isAfter(start)).toList();
  }

  // Admin features placeholders
  Future<void> signIn(String id, String password) async {}
  Future<void> signOut() async {}

  // Mock user
  MockUser get currentUser => MockUser("admin");
}

class MockUser {
  final String email;
  MockUser(this.email);
}
