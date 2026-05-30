import 'package:flutter/material.dart';
import '../../core/services/storage_service.dart';

class OfflineScreen extends StatefulWidget {
  const OfflineScreen({Key? key}) : super(key: key);

  @override
  State<OfflineScreen> createState() => _OfflineScreenState();
}

class _OfflineScreenState extends State<OfflineScreen> {
  Map<String, dynamic> data = {};

  @override
  void initState() {
    super.initState();
    final box = StorageService.getProgressBox();
    final raw = box.toMap();
    setState(() => data = raw.map((key, value) => MapEntry(key.toString(), value)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Offline'), backgroundColor: const Color(0xFF3A7BD5)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: data.entries.map((e) => ListTile(title: Text(e.key), trailing: Text(e.value.toString()))).toList(),
        ),
      ),
    );
  }
}


