import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class EveningAdhkarPage extends StatefulWidget {
  const EveningAdhkarPage({super.key});

  @override
  State<EveningAdhkarPage> createState() => _EveningAdhkarPageState();
}

class _EveningAdhkarPageState extends State<EveningAdhkarPage> {
  late VideoPlayerController _controller;
    Map<int, int> progress = {};


  final List<Map<String, dynamic>> adhkarList = [

{
"text": "أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ\nاللّهُ لا إِلَهَ إِلاّ هُوَ الْحَيُّ الْقَيُّومُ لا تَأْخُذُهُ سِنَةٌ وَلا نَوْمٌ...",
"repeat": 1
},

{
"text": "قُلْ هُوَ ٱللَّهُ أَحَدٌ\nٱللَّهُ ٱلصَّمَدُ\nلَمْ يَلِدْ وَلَمْ يُولَدْ\nوَلَمْ يَكُن لَّهُۥ كُفُوًا أَحَدٌ",
"repeat": 3
},

{
"text": "قُلْ أَعُوذُ بِرَبِّ ٱلْفَلَقِ...",
"repeat": 3
},

{
"text": "قُلْ أَعُوذُ بِرَبِّ ٱلنَّاسِ...",
"repeat": 3
},

{
"text": "أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ وَالْحَمْدُ لِلَّهِ، لا إِلَهَ إِلاَّ اللَّهُ وَحْدَهُ لا شَرِيكَ لَهُ...",
"repeat": 1
},

{
"text": "اللّهُـمَّ بِكَ أَمْسَيْـنا وَبِكَ أَصْبَحْنا وَبِكَ نَحْيا وَبِكَ نَمُوتُ وَإِلَيْكَ الْمَصِيرُ",
"repeat": 1
},

{
"text": "اللّهُـمَّ أَنْتَ رَبِّـي لا إلهَ إلاّ أَنْتَ، خَلَقْتَني وَأَنا عَبْـدُك...",
"repeat": 1
},

{
"text": "رَضيـتُ بِاللهِ رَبّـاً وَبِالإسْلامِ ديناً وَبِمُحَمَّدٍ صلى الله عليه وسلم نَبِيّاً",
"repeat": 3
},

{
"text": "يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ، أَصْلِحْ لِي شَأْنِي كُلَّهُ...",
"repeat": 1
},

{
"text": "اللّهُـمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْكُفْرِ وَالْفَقْرِ...",
"repeat": 3
},

{
"text": "حَسْبِيَ اللَّهُ لا إِلَهَ إِلاَّ هُوَ عَلَيْهِ تَوَكَّلْتُ...",
"repeat": 7
},

{
"text": "أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ",
"repeat": 3
},

{
"text": "اللّهُـمَّ صَلِّ وَسَلِّمْ عَلَى نَبِيِّنَا مُحَمَّد",
"repeat": 10
},

{
"text": "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ",
"repeat": 100
},

{
"text": "أستغفر الله وأتوب إليه",
"repeat": 100
},

];


  @override
  void initState() {
    super.initState();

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
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "Evening Adhka-أذكار المساء",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // 🎥 Background Video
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

          // 🌑 Overlay
          Container(color: Colors.black.withOpacity(0.5)),

          // 📜 Scrollable Adhkar
          SafeArea(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: adhkarList.length,
              itemBuilder: (context, index) {
                final dhikr = adhkarList[index];

                 final currentCount = progress[index] ?? 0;
                final requiredCount = dhikr["repeat"] as int;
                final isCompleted = currentCount >= requiredCount;

          return Padding(
  padding: const EdgeInsets.only(bottom: 16),
  child: GestureDetector(
    onTap: () {
      setState(() {
        if (currentCount < requiredCount) {
          progress[index] = currentCount + 1;
        }
      });
    },
    child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: isCompleted
                ? Colors.green.withOpacity(0.25)
                : Colors.white.withOpacity(0.08),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
            ),
          ),
          child: Column(
            children: [
              Text(
                dhikr["text"],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "$currentCount / $requiredCount",
                style: TextStyle(
                  color: isCompleted
                      ? Colors.greenAccent
                      : Colors.white70,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  ),
);
              },
            ),
          ),
        ],
      ),
    );
  }
}
