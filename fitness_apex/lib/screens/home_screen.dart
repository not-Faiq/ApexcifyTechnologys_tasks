import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/fitness.dart';
import '../widgets/entry_tile.dart';
import 'add_entry_screen.dart';
import 'dashboard_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Fitness> entries = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await DBHelper().getAllFitness();
    setState(() => entries = list);
  }

  Future<void> _goAdd() async {
    final res = await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddEntryScreen()));
    if (res == true) _load();
  }

  void _delete(int id) async {
    await DBHelper().deleteFitness(id);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DashboardScreen()));
            },
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goAdd,
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: entries.isEmpty
            ? ListView(
          children: const [
            SizedBox(height: 80),
            Center(child: Text('No entries. Tap + to add your first entry.')),
          ],
        )
            : ListView.builder(
          itemCount: entries.length,
          itemBuilder: (context, index) {
            final e = entries[index];
            return EntryTile(
              entry: e,
              onDelete: () => _delete(e.id!),
            );
          },
        ),
      ),
    );
  }
}