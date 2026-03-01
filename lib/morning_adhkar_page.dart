import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class MorningAdhkarPage extends StatefulWidget {
  const MorningAdhkarPage({super.key});

  @override
  State<MorningAdhkarPage> createState() => _MorningAdhkarPageState();
}

class _MorningAdhkarPageState extends State<MorningAdhkarPage> {
  late VideoPlayerController _controller;
  Map<int, int> progress = {};

 final List<Map<String, dynamic>> adhkarList = [

{
"text": "أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ\nاللّهُ لا إِلَهَ إِلاّ هُوَ الْحَيُّ الْقَيُّومُ لا تَأْخُذُهُ سِنَةٌ وَلا نَوْمٌ لَّهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ...",
"repeat": 1
},

{
"text": "بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيمِ\nقُلْ هُوَ ٱللَّهُ أَحَدٌ\nٱللَّهُ ٱلصَّمَدُ\nلَمْ يَلِدْ وَلَمْ يُولَدْ\nوَلَمْ يَكُن لَّهُۥ كُفُوًا أَحَدٌ",
"repeat": 3
},

{
"text": "بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيمِ\nقُلْ أَعُوذُ بِرَبِّ ٱلْفَلَقِ\nمِن شَرِّ مَا خَلَقَ\nوَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ\nوَمِن شَرِّ ٱلنَّفَّـٰثَـٰتِ فِي ٱلْعُقَدِ\nوَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ",
"repeat": 3
},

{
"text": "بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيمِ\nقُلْ أَعُوذُ بِرَبِّ ٱلنَّاسِ\nمَلِكِ ٱلنَّاسِ\nإِلَـٰهِ ٱلنَّاسِ\nمِن شَرِّ ٱلْوَسْوَاسِ ٱلْخَنَّاسِ\nٱلَّذِي يُوَسْوِسُ فِي صُدُورِ ٱلنَّاسِ\nمِنَ ٱلْجِنَّةِ وَٱلنَّاسِ",
"repeat": 3
},

{
"text": "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ وَالْحَمْدُ لِلَّهِ، لا إِلَهَ إِلاَّ اللَّهُ وَحْدَهُ لا شَرِيكَ لَهُ...",
"repeat": 1
},

{
"text": "اللّهُـمَّ بِكَ أَصْبَـحْنا وَبِكَ أَمْسَيْـنا وَبِكَ نَحْيا وَبِكَ نَمُوتُ وَإِلَيْكَ النُّشُورُ",
"repeat": 1
},

{
"text": "اللّهُـمَّ أَنْتَ رَبِّـي لا إلهَ إلاّ أَنْتَ، خَلَقْتَني وَأَنا عَبْـدُك وَأَنا عَلى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ...",
"repeat": 1
},

{
"text": "رَضيـتُ بِاللهِ رَبّـاً وَبِالإسْلامِ ديناً وَبِمُحَمَّدٍ صلى الله عليه وسلم نَبِيّاً",
"repeat": 3
},

{
"text": "اللّهُـمَّ إِنِّي أَصْبَـحْتُ أُشْهِدُكَ وَأُشْهِدُ حَمَلَةَ عَرْشِكَ...",
"repeat": 4
},

{
"text": "اللّهُـمَّ مَا أَصْبَحَ بِي مِنْ نِعْمَةٍ أَوْ بِأَحَدٍ مِنْ خَلْقِكَ...",
"repeat": 1
},

{
"text": "يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ، أَصْلِحْ لِي شَأْنِي كُلَّهُ...",
"repeat": 1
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
"text": "لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ",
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
          "Morning Adhkar-أذكار الصباح",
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
