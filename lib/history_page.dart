import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:intl/intl.dart';
import 'package:hive/hive.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late Box box;
  Map<int, int> monthlyData = {};

  late VideoPlayerController _controller;

  int get totalGridItems {
    int total = daysInMonth + firstWeekdayOfMonth - 1;

    // Add extra empty cells to complete last week
    int remainder = total % 7;
    if (remainder != 0) {
      total += (7 - remainder);
    }

    return total;
  }

  void loadMonthlyData() {
    final now = DateTime.now();

    Map<int, int> tempData = {};

    for (var key in box.keys) {
      if (key is String) {
        final parts = key.split("-");

        if (parts.length == 3) {
          int year = int.parse(parts[0]);
          int month = int.parse(parts[1]);
          int day = int.parse(parts[2]);

          if (year == now.year && month == now.month) {
            tempData[day] = box.get(key);
          }
        }
      }
    }

    setState(() {
      monthlyData = tempData;
    });
  }

  int get monthlyTotal {
    return monthlyData.values.fold(0, (sum, item) => sum + item);
  }

  DateTime now = DateTime.now();

  int get daysInMonth {
    final firstDayNextMonth = DateTime(now.year, now.month + 1, 1);
    final lastDayThisMonth = firstDayNextMonth.subtract(
      const Duration(days: 1),
    );
    return lastDayThisMonth.day;
  }

  int get firstWeekdayOfMonth {
    return DateTime(now.year, now.month, 1).weekday;
  }

  @override
  void initState() {
    super.initState();

    // 🔥 Open Hive box
    box = Hive.box('tasbihBox');

    // 🔥 Load saved monthly data
    loadMonthlyData();

    // 🎥 Video
    _controller =
        VideoPlayerController.asset('assets/images/tree_background.mp4')
          ..setLooping(true)
          ..setVolume(0)
          ..initialize().then((_) {
            _controller.play();
            setState(() {});
          });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();

    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text("History", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        shadowColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Stack(
        children: [
          // 🎥 Video Background
          if (_controller.value.isInitialized)
            SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _controller.value.size.width,
                  height: _controller.value.size.height,
                  child: VideoPlayer(_controller),
                ),
              ),
            ),

          // 🌑 Dark overlay for readability
          Container(color: Colors.black.withOpacity(0.5)),

          // 🧱 Your Page Content
          SafeArea(
            child: Column(
              children: [
                // 🔥 Monthly Total Card
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.green.withOpacity(0.25),
                    border: Border.all(
                      color: Colors.greenAccent.withOpacity(0.4),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        DateFormat('MMMM yyyy').format(now),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const Text(
                        "Monthly Total",
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "$monthlyTotal",
                        style: const TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // 📅 Calendar Grid
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: GridView.builder(
                          itemCount: totalGridItems,
                          gridDelegate:  const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 60,
                                crossAxisSpacing: 6,
                                mainAxisSpacing: 6,
                                childAspectRatio: 1,
                              ),

                          itemBuilder: (context, index) {
                            if (index < firstWeekdayOfMonth - 1) {
                              return const SizedBox();
                            }

                            int day = index - (firstWeekdayOfMonth - 2);
                            if (day > daysInMonth) {
                              return const SizedBox();
                            }
                            bool isToday =
                                day == now.day &&
                                now.month == DateTime.now().month &&
                                now.year == DateTime.now().year;

                            int? value = monthlyData[day];

                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: value != null
                                    ? Colors.green.withOpacity(0.35)
                                    : Colors.white.withOpacity(0.08),
                                border: Border.all(
                                  color: isToday
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.1),
                                  width: isToday ? 2 : 1,
                                ),
                                boxShadow: isToday
                                    ? [
                                        BoxShadow(
                                          color: Colors.greenAccent.withOpacity(
                                            0.4,
                                          ),
                                          blurRadius: 12,
                                          spreadRadius: 1,
                                        ),
                                      ]
                                    : [],
                              ),

                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "$day",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if (value != null)
                                    Text(
                                      "$value",
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: Colors.white70,
                                      ),
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
