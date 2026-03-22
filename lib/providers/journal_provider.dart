import 'package:flutter/material.dart';
import '../models/journal_entry.dart';

class JournalProvider with ChangeNotifier {
  final List<JournalEntry> _entries = [];

  List<JournalEntry> get entries => _entries;

  void addEntry(String title, String description) {
    final entry = JournalEntry(
      title: title,
      description: description,
      date: DateTime.now(),
    );

    _entries.add(entry);
    notifyListeners();
  }
}