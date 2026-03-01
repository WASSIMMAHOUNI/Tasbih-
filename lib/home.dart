import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:ui';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'history_page.dart';
import 'package:hive/hive.dart';
import 'about_page.dart';
import 'morning_adhkar_page.dart';
import 'evening_adhkar_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Box box;

  late VideoPlayerController _controller;
  final AudioPlayer _audioPlayer = AudioPlayer();

  int count = 0;
  bool isPressing = false;
  bool isPressing1 = false;

  bool customModeEnabled = false;
  int? customTarget;
  bool hasNotifiedTarget = false;

  bool isTapAreaPressed = false;

  void saveDailyCount() {
    final now = DateTime.now();
    final key = "${now.year}-${now.month}-${now.day}";

    box.put(key, count);
  }

  void loadTodayCount() {
    final now = DateTime.now();
    final key = "${now.year}-${now.month}-${now.day}";

    final savedCount = box.get(key);

    if (savedCount != null) {
      setState(() {
        count = savedCount;
      });
    }
  }

  void startPress() {
    setState(() {
      isPressing = true;
    });
  }

  void endPress() {
    setState(() {
      isPressing = false;
    });
  }

  void incrementcounter() {
    setState(() {
      count++;
      if (customModeEnabled &&
          customTarget != null &&
          count == customTarget &&
          !hasNotifiedTarget) {
        hasNotifiedTarget = true;
        _vibrate();
      }
    });
    _audioPlayer.play(AssetSource('sounds/Pop_New_1.wav'));
    saveCount();
    saveDailyCount();
  }

  void _vibrate() async {
    bool canVibrate = await Vibrate.canVibrate;
    if (canVibrate) {
      Vibrate.feedback(FeedbackType.medium);
    }
  }

  void resetcounter() {
    setState(() {
      count = 0;
      hasNotifiedTarget = false;
    });
    saveCount();
  }

  void showCustomDialog() {
    int? tempTarget;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Custom Target'),
          content: TextField(
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: 'Enter a number'),
            onChanged: (value) {
              tempTarget = int.tryParse(value);
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (tempTarget != null && tempTarget! > 0) {
                  setState(() {
                    customTarget = tempTarget;
                    customModeEnabled = true;
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  bool get isTargetReached {
    return customModeEnabled && customTarget != null && count == customTarget;
  }

  void disableCustomMode() {
    setState(() {
      customModeEnabled = false;
      customTarget = null;
      hasNotifiedTarget = false;
    });
  }

  Future<void> loadCount() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      count = prefs.getInt('count') ?? 0;
    });
  }

  Future<void> saveCount() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('count', count);
  }

  @override
  void initState() {
    super.initState();
    box = Hive.box('tasbihBox');
    loadTodayCount();
    loadCount();
    _controller = VideoPlayerController.asset(
      'assets/images/tree_background.mp4',
    );
    _controller.initialize().then((_) {
      setState(() {});
    });
    _controller.setLooping(true);
    _controller.setVolume(0.0);
    _controller.play();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        // backgroundColor: Color(0xFF0A2F2B).withOpacity(0.9),
        //Color(0xFF1B4332).withOpacity(0.9),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0B2522).withOpacity(0.92),
                Color(0xFF081C18).withOpacity(0.9),
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Tasbih Tracker',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),

                ListTile(
                  leading: const Icon(
                    Icons.calendar_month,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'History',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HistoryPage(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.wb_sunny, color: Colors.white70),
                  title: const Text(
                    'أذكار الصباح ',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MorningAdhkarPage(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.nights_stay, color: Colors.white70),
                  title: const Text(
                    'أذكار المساء',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EveningAdhkarPage(),
                      ),
                    );
                  },
                ),
                //   ListTile(
                //   leading: const Icon(Icons.settings, color: Colors.white70),
                //   title: const Text(
                //     'Settings',
                //     style: TextStyle(color: Colors.white),
                //   ),
                // ),
                ListTile(
                  leading: const Icon(
                    Icons.person_outline,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'About Me',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AboutPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),

      body: Stack(
        children: [
          _controller.value.isInitialized
              ? SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                )
              : Container(color: Colors.black),

          Column(
            children: [
              // Upper Half of the app
              Expanded(
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(scale: animation, child: child);
                    },
                    child: Text(
                      '$count',
                      key: ValueKey(count),
                      style: TextStyle(
                        fontSize: 65,
                        color: isTargetReached
                            ? Colors.greenAccent
                            : Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              // Lower Half of the app
              Expanded(
                child: GestureDetector(
                  onTapDown: (_) {
                    setState(() {
                      isTapAreaPressed = true;
                    });
                  },
                  onTapUp: (_) {
                    setState(() {
                      isTapAreaPressed = false;
                    });
                    incrementcounter();
                  },
                  onTapCancel: () {
                    setState(() {
                      isTapAreaPressed = false;
                    });
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(0),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 100),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: isTapAreaPressed
                            ? Colors.white.withOpacity(0.15)
                            : Colors.transparent,
                      ),

                      child: const Center(
                        child: Text(
                          'اضغط',
                          style: TextStyle(fontSize: 15, color: Colors.white70),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Reset Button
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 40, left: 16, right: 16),

              child: GestureDetector(
                onTapDown: (_) {
                  setState(() {
                    isPressing1 = true;
                  });
                },

                onTapUp: (_) {
                  setState(() {
                    isPressing1 = false;
                  });
                },
                onTapCancel: () {
                  setState(() {
                    isPressing1 = false;
                  });
                },
                onLongPress: resetcounter,

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: isPressing1
                            ? Colors.white.withOpacity(0.4)
                            : Colors.white.withOpacity(0.2),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: const Text(
                        'Hold to Reset',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Custom Target Button
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 40, left: 16, right: 16),

              child: GestureDetector(
                onTapDown: (_) {
                  startPress();
                },
                onTapUp: (_) {
                  endPress();
                },
                onTapCancel: () {
                  endPress();
                },
                onTap: () {
                  showCustomDialog();
                },
                onLongPress: () {
                  disableCustomMode();
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: isPressing
                            ? Colors.white.withOpacity(0.4)
                            : Colors.white.withOpacity(0.2),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),

                      child: const Text(
                        'Custom',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Align(
            alignment: Alignment.topLeft,
            child: Builder(
              builder: (context) => Padding(
                padding: const EdgeInsets.only(top: 40, left: 16, right: 16),

                child: GestureDetector(
                  onTapDown: (_) {
                    startPress();
                  },
                  onTapUp: (_) {
                    endPress();
                  },
                  onTapCancel: () {
                    endPress();
                  },
                  onTap: () {
                    Scaffold.of(context).openDrawer();
                  },

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),

                        decoration: BoxDecoration(
                          color: isPressing
                              ? Colors.white.withOpacity(0.4)
                              : Colors.white.withOpacity(0.2),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: const Icon(
                          Icons.menu,
                          color: Colors.white,
                          size: 25,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
