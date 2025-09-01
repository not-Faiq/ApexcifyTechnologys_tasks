import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../db/db_helper.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Map<String, Map<String,int>> totals = {};
  final int days = 7;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final t = await DBHelper().getTotalsForLastDays(days);
    setState(() => totals = t);
  }

  List<BarChartGroupData> _makeBarGroups() {
    final keys = totals.keys.toList();
    List<BarChartGroupData> groups = [];
    for (int i = 0; i < keys.length; i++) {
      final date = keys[i];
      final steps = totals[date]?['steps'] ?? 0;
      // scale steps down for display (e.g., thousands)
      final double displayValue = (steps / 1000.0);
      groups.add(BarChartGroupData(
        x: i,
        barRods: [BarChartRodData(toY: displayValue, width: 14)],
      ));
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    final dates = totals.keys.toList();
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const Text('Last 7 days - Steps (in thousands)', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: totals.isEmpty
                  ? const Center(child: Text('No data yet'))
                  : BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: (totals.values.map((v) => (v['steps'] ?? 0) / 1000.0).fold<double>(0, (a,b)=> a>b?a:b)) + 1,
                  barGroups: _makeBarGroups(),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          int idx = value.toInt();
                          if (idx < 0 || idx >= dates.length) return const SizedBox.shrink();
                          final label = dates[idx].split('-').sublist(1).join('-'); // mm-dd
                          return SideTitleWidget(child: Text(label, style: const TextStyle(fontSize: 10)), axisSide: meta.axisSide);
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
                  ),
                  gridData: FlGridData(show: true),
                ),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _load, child: const Text('Refresh'))
          ],
        ),
      ),
    );
  }
}
