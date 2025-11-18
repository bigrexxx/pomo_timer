import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pomo_timer/pages/EndSessionConfirmationScreen.dart';
import 'package:pomo_timer/pages/FinishedPomodorosScreen.dart';
import 'package:pomo_timer/pages/home.dart';
// Note: Assuming TimerRingWidget, ControlButtons, and CycleProgressDots
// remain defined as in your original code.

// --- Placeholder images and constants (unchanged) ---

const TextStyle _pixelTextStyle = TextStyle(
  fontFamily: 'PixelatedFont',
  fontSize: 24,
  fontWeight: FontWeight.bold,
  color: Color(0xFFE47C5E),
);

const TextStyle _subTextStyle = TextStyle(
  fontFamily: 'PixelatedFont',
  fontSize: 16,
  color: Color(0xFFE47C5E),
);

const TextStyle _timerTextStyle = TextStyle(
  fontFamily: 'PixelatedFont',
  fontSize: 32,
  fontWeight: FontWeight.bold,
  color: Color(0xFFE47C5E),
);

const Color _backgroundColor = Color(0xFFFFF0EB);
const Color _primaryColor = Color(0xFFD25B3E);
const Color _secondaryColor = Color(0xFFF7D5C4);

const Widget _pixelCharacterImage =
Image(image: AssetImage('images/pixel_girl.png'), height: 100);

// ------------------------------------------------------------------
// --- MODIFIED Main Activepage Widget (Accepts custom parameters) ---
// ------------------------------------------------------------------

class Activepage extends StatefulWidget {
  // 1. Define custom parameters in the constructor
  final int totalCycles;
  final int workDuration; // in seconds
  final int restDuration; // in seconds

  const Activepage ({
    super.key,
    // Use the original code's defaults as fallback if no custom values are provided
    this.totalCycles = 4,
    this.workDuration = 300, // 5 minutes
    this.restDuration = 60,  // 1 minute
  });

  @override
  State<Activepage> createState() => _Activepage();
}

class _Activepage extends State<Activepage> {
  // 2. State variables that hold the values passed by the widget
  late int totalCycles;
  late int workDuration;
  late int restDuration;

  // Existing timer state variables
  late int currentCycle;
  late int remainingDuration;
  late int totalDuration;
  bool isRunning = false;
  bool isWorkPhase = true;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    // 3. Initialize state variables from widget properties (custom values)
    totalCycles = widget.totalCycles;
    workDuration = widget.workDuration;
    restDuration = widget.restDuration;

    _resetTimer();
  }

  void _resetTimer() {
    setState(() {
      currentCycle = 1;
      // Start with the custom work duration
      totalDuration = workDuration;
      remainingDuration = workDuration;
      isWorkPhase = true;
      isRunning = false;
    });
    timer?.cancel();
  }

  void _toggleTimer() {
    if (isRunning) {
      timer?.cancel();
    } else {
      timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (remainingDuration > 0) {
          setState(() => remainingDuration--);
        } else {
          _nextPhase();
        }
      });
    }
    setState(() => isRunning = !isRunning);
  }

  void _nextPhase() {
    timer?.cancel();

    if (isWorkPhase) {
      // Switch to rest (using custom rest duration)
      setState(() {
        isWorkPhase = false;
        totalDuration = restDuration;
        remainingDuration = restDuration;
      });
    } else {
      // Finish a cycle
      if (currentCycle < totalCycles) {
        // Switch to next work cycle (using custom work duration)
        setState(() {
          currentCycle++;
          isWorkPhase = true;
          totalDuration = workDuration;
          remainingDuration = workDuration;
        });
      } else {
        // All cycles done
        _resetTimer();
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const FinishedPomodorosScreen(),
          ),
        );
      }

    }

    // Automatically start next phase
    setState(() => isRunning = false);
    _toggleTimer();
  }

  void _cancelTimer() {
    _resetTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String nextPhaseName = isWorkPhase
        ? 'Rest $currentCycle'
        : (currentCycle < totalCycles ? 'Work ${currentCycle + 1}' : 'Finished!');

    int remainingCycles = totalCycles - currentCycle;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: _primaryColor),
            onPressed: () =>  Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const EndSessionConfirmationScreen()),
            )
        ),
      ),
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              // --- Header ---
              Column(
                children: [
                  Text(isWorkPhase ? 'Work Cycle $currentCycle' : 'Rest Cycle $currentCycle', style: _pixelTextStyle),
                  const SizedBox(height: 4),
                  Text(
                    '$remainingCycles cycles remaining',
                    style: _subTextStyle.copyWith(
                      fontSize: 14,
                      color: _primaryColor.withOpacity(0.8),
                    ),
                  ),
                ],
              ),

              // --- Timer Ring ---
              TimerRingWidget(
                totalDuration: totalDuration,
                remainingDuration: remainingDuration,
              ),

              // --- Controls ---
              ControlButtons(
                onCancel: _cancelTimer,
                onTogglePause: _toggleTimer,
                isRunning: isRunning,
              ),

              // --- Cycle Dots ---
              CycleProgressDots(currentCycle: currentCycle, totalCycles: totalCycles),

              // --- Up Next ---
              Column(
                children: [
                  Text('Up Next',
                      style: _subTextStyle.copyWith(
                          color: _primaryColor.withOpacity(0.5))),
                  const SizedBox(height: 4),
                  Text(nextPhaseName, style: _pixelTextStyle),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// (TimerRingWidget, ControlButtons, CycleProgressDots remain the same as provided in the prompt)
// ...
// --- Timer Ring Widget ---

class TimerRingWidget extends StatelessWidget {
  final int totalDuration;
  final int remainingDuration;

  const TimerRingWidget({
    super.key,
    required this.totalDuration,
    required this.remainingDuration,
  });

  @override
  Widget build(BuildContext context) {
    double progress = remainingDuration / totalDuration;
    String minutes = (remainingDuration ~/ 60).toString().padLeft(2, '0');
    String seconds = (remainingDuration % 60).toString().padLeft(2, '0');
    String formattedTime = '$minutes:$seconds';

    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background ring
          SizedBox(
            width: 200,
            height: 200,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: 15,
              valueColor: const AlwaysStoppedAnimation<Color>(_secondaryColor),
            ),
          ),
          // Foreground ring
          SizedBox(
            width: 200,
            height: 200,
            child: Transform.rotate(
              angle: -3.14159 / 2,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 15,
                valueColor: const AlwaysStoppedAnimation<Color>(_primaryColor),
              ),
            ),
          ),
          // Center content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _pixelCharacterImage,
              const SizedBox(height: 10),
              Text(formattedTime, style: _timerTextStyle),
            ],
          ),
        ],
      ),
    );
  }
}

// --- Control Buttons ---

class ControlButtons extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onTogglePause;
  final bool isRunning;

  const ControlButtons({
    super.key,
    required this.onCancel,
    required this.onTogglePause,
    required this.isRunning,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        InkWell(
          onTap: onCancel,
          child: Container(
            width: 100,
            height: 100,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/Cancel_button.png'),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: onTogglePause,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: isRunning
                    ?  AssetImage('images/Pause_button.png') :  AssetImage('images/Play_button.png'),
                fit: BoxFit.contain,
              ),
            ),

            // child: Center(
            //   child: Icon(
            //     isRunning ? Icons.pause : Icons.play_arrow,
            //     color: _primaryColor,
            //     size: 40,
            //   ),
            // ),
          ),
        ),
      ],
    );
  }
}

// --- Cycle Dots ---

class CycleProgressDots extends StatelessWidget {
  final int currentCycle;
  final int totalCycles;

  const CycleProgressDots({
    super.key,
    required this.currentCycle,
    required this.totalCycles,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalCycles, (index) {
        bool isCurrent = index + 1 == currentCycle;
        bool isCompleted = index + 1 < currentCycle;

        Color dotColor;
        if (isCurrent) {
          dotColor = _primaryColor;
        } else if (isCompleted) {
          dotColor = _primaryColor.withOpacity(0.5);
        } else {
          dotColor = _secondaryColor;
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6.0),
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: dotColor,
              borderRadius: BorderRadius.circular(6),
              border: isCurrent
                  ? Border.all(color: _primaryColor, width: 2)
                  : null,
            ),
          ),
        );
      }),
    );
  }
}



