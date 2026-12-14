import 'dart:math';
import 'package:flutter/material.dart';

// ---------------------------------------------------------------
// Simple data (hard-coded so it is easy to understand)
// ---------------------------------------------------------------
class Category {
  final String name;
  final int percent;
  final Color color;

  Category(this.name, this.percent, this.color);
}

final List<Category> categories = [
  Category('Bills', 32, Colors.purple),
  Category('Food', 29, Colors.orange),
  Category('Transport', 13, Colors.blue),
  Category('Shopping', 12, Colors.pink),
  Category('Health', 6, Colors.red),
  Category('Fun', 8, Colors.teal),
];

// Spending per week (in thousands)
final List<double> weeklySpending = [8.2, 11.4, 9.8, 10.6];

const Color darkGreen = Color(0xFF0B7A5A);
const Color lightGreen = Color(0xFFA0D6C3);

// ---------------------------------------------------------------
// Main screen
// ---------------------------------------------------------------
class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  // 0 = Week, 1 = Month, 2 = Year
  int selectedTab = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),

      // ---------- Body ----------
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Summary',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              buildTabs(),
              const SizedBox(height: 12),

              buildMonthSelector(),
              const SizedBox(height: 12),

              buildDonutCard(),
              const SizedBox(height: 12),

              buildBarCard(),
            ],
          ),
        ),
      ),

      // ---------- Green + button in the middle ----------
      floatingActionButton: FloatingActionButton(
        backgroundColor: darkGreen,
        shape: const CircleBorder(),
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // ---------- Bottom bar ----------
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 6,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navItem(Icons.home_outlined, 'Home', false),
            navItem(Icons.list, 'Expenses', false),
            const SizedBox(width: 40), // space for the + button
            navItem(Icons.bar_chart, 'Summary', true),
            navItem(Icons.tune, 'Settings', false),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------
  // Small widgets (each part of the screen is its own function)
  // ---------------------------------------------------------------

  // Week | Month | Year
  Widget buildTabs() {
    final List<String> tabs = ['Week', 'Month', 'Year'];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final bool isSelected = selectedTab == index;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTab = index;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  tabs[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? Colors.black : Colors.grey.shade600,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // < October 2026 >
  Widget buildMonthSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.chevron_left, size: 20),
        SizedBox(width: 8),
        Text('October 2026', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(width: 8),
        Icon(Icons.chevron_right, size: 20),
      ],
    );
  }

  // Card with the donut chart + legend
  Widget buildDonutCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: Row(
        children: [
          // Donut chart
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(120, 120),
                  painter: DonutPainter(categories),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text('Total',
                        style: TextStyle(fontSize: 11, color: Colors.grey)),
                    Text('Rs 40,000',
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),

          // Legend (color dot + name + percent)
          Expanded(
            child: Column(
              children: categories.map((c) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: c.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(c.name, style: const TextStyle(fontSize: 12)),
                      ),
                      Text('${c.percent}%',
                          style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // Card with the weekly bars
  Widget buildBarCard() {
    final double maxValue = weeklySpending.reduce(max); // biggest number

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Spending by week',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Highest: Week 2',
                  style: TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(weeklySpending.length, (index) {
              final double value = weeklySpending[index];
              final bool isHighest = value == maxValue;
              final double barHeight = (value / maxValue) * 90;

              return Column(
                children: [
                  Text('${value}k',
                      style: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Container(
                    width: 40,
                    height: barHeight,
                    decoration: BoxDecoration(
                      color: isHighest ? darkGreen : lightGreen,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(6),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text('Wk${index + 1}',
                      style: const TextStyle(fontSize: 11)),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  // One item in the bottom bar
  Widget navItem(IconData icon, String label, bool isActive) {
    final Color color = isActive ? darkGreen : Colors.grey;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        Text(label, style: TextStyle(fontSize: 10, color: color)),
      ],
    );
  }

  // White rounded box used by both cards
  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    );
  }
}

// ---------------------------------------------------------------
// Draws the donut chart (one arc per category)
// ---------------------------------------------------------------
class DonutPainter extends CustomPainter {
  final List<Category> data;

  DonutPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    const double strokeWidth = 14;
    final Rect rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    double startAngle = -pi / 2; // start at the top

    for (final item in data) {
      final double sweep = (item.percent / 100) * 2 * pi;

      final Paint paint = Paint()
        ..color = item.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;

      canvas.drawArc(rect, startAngle, sweep, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}