import 'package:flutter/material.dart';
import 'package:pomo_timer/pages/ActivePage.dart';
import 'package:pomo_timer/pages/EndSessionConfirmationScreen.dart';

// --- Reused Placeholder images and constants ---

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

const Color _backgroundColor = Color(0xFFFFF0EB);
const Color _primaryColor = Color(0xFFD25B3E);
const Color _secondaryColor = Color(0xFFF7D5C4);

// --- CustomCycleSettingPage Widget (Stateful for Customization) ---

class CustomCycleSettingPage extends StatefulWidget {
  const CustomCycleSettingPage({super.key});

  @override
  State<CustomCycleSettingPage> createState() => _CustomCycleSettingPageState();
}

class _CustomCycleSettingPageState extends State<CustomCycleSettingPage> with SingleTickerProviderStateMixin {
  // Customizable state variables (Default values in minutes/cycles)
  int _workDurationMinutes = 25;
  int _restDurationMinutes = 5;
  int _totalCycles = 2;

  // Animation controller and animations
  late AnimationController _controller;
  late List<Animation<Offset>> _slideAnimations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();

    // Create staggered slide animations for the 3 setting rows
    _slideAnimations = List.generate(3, (index) {
      double begin = 0.2 + (index * 0.2);
      double end = begin + 0.3;
      return Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(begin.clamp(0.0, 1.0), end.clamp(0.0, 1.0), curve: Curves.easeOutCubic),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // --- Logic to update the settings ---
  void _updateSetting(String setting, int amount) {
    setState(() {
      switch (setting) {
        case 'work':
          _workDurationMinutes = (_workDurationMinutes + amount).clamp(1, 60); // 1 to 60 minutes
          break;
        case 'rest':
          _restDurationMinutes = (_restDurationMinutes + amount).clamp(1, 30);  // 1 to 30 minutes
          break;
        case 'cycles':
          _totalCycles = (_totalCycles + amount).clamp(1, 8); // 1 to 8 cycles
          break;
      }
    });
  }

  // --- Action for the main button (Now passes data to Activepage) ---
  void _startCycle(BuildContext context) {
    // Navigate to Activepage and pass the durations in seconds
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => Activepage(
          // Pass the user's custom settings to Activepage
          // Assuming Activepage is updated to accept these (see next step)
          workDuration: _workDurationMinutes * 60,
          restDuration: _restDurationMinutes * 60,
          totalCycles: _totalCycles,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: _backgroundColor,
        elevation: 0,
      ),
      backgroundColor: _backgroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: constraints.maxWidth * 0.06,
                  vertical: constraints.maxHeight * 0.02,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    // --- Header Row ---
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: _primaryColor),
                          onPressed: () => Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (context) => const EndSessionConfirmationScreen()),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Set Your Cycle',
                          style: _pixelTextStyle.copyWith(fontSize: 20),
                        ),
                      ],
                    ),
                    SizedBox(height: constraints.maxHeight * 0.05),

                    // --- Animated Setting Rows (Work Duration) ---
                    _AnimatedSettingRow(
                      slideAnimation: _slideAnimations[0],
                      title: 'Work duration',
                      value: '$_workDurationMinutes minutes',
                      onIncrement: () => _updateSetting('work', 5), // Increment by 5 mins
                      onDecrement: () => _updateSetting('work', -5), // Decrement by 5 mins
                      isCustomizable: true,
                    ),
                    SizedBox(height: constraints.maxHeight * 0.03),

                    // --- Animated Setting Rows (Number of Pomodoros) ---
                    _AnimatedSettingRow(
                      slideAnimation: _slideAnimations[1],
                      title: 'Number of pomodoros',
                      value: '$_totalCycles',
                      onIncrement: () => _updateSetting('cycles', 1), // Increment by 1 cycle
                      onDecrement: () => _updateSetting('cycles', -1), // Decrement by 1 cycle
                      isCustomizable: true,
                      isTime: false,
                    ),
                    SizedBox(height: constraints.maxHeight * 0.03),

                    // --- Animated Setting Rows (Rest Duration) ---
                    _AnimatedSettingRow(
                      slideAnimation: _slideAnimations[2],
                      title: 'Rest Duration',
                      value: '$_restDurationMinutes minutes',
                      onIncrement: () => _updateSetting('rest', 1), // Increment by 1 min
                      onDecrement: () => _updateSetting('rest', -1), // Decrement by 1 min
                      isCustomizable: true,
                    ),

                    SizedBox(height: constraints.maxHeight * 0.1),

                    // --- Animated Start Cycle Button ---
                    Center(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: constraints.maxHeight * 0.05),
                        child: _StartCyclePixelButton(
                          onPressed: () => _startCycle(context),
                          text: 'Start Cycle',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- Animated Reusable Widget for a single setting display row (Now Interactive) ---
class _AnimatedSettingRow extends StatelessWidget {
  final Animation<Offset> slideAnimation;
  final String title;
  final String value;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final bool isCustomizable;
  final bool isTime;

  const _AnimatedSettingRow({
    required this.slideAnimation,
    required this.title,
    required this.value,
    this.onIncrement,
    this.onDecrement,
    this.isCustomizable = false,
    this.isTime = true,
  });

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: slideAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(title, style: _subTextStyle),
          const SizedBox(height: 8),

          // Customization Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Decrement Button
              _PixelIconButton(
                icon: Icons.remove,
                onTap: onDecrement ?? () {},
              ),

              // Value Display
              Text(value, style: _pixelTextStyle.copyWith(fontSize: 24)),

              // Increment Button
              _PixelIconButton(
                icon: Icons.add,
                onTap: onIncrement ?? () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- Reusable Icon Button for Increment/Decrement ---
class _PixelIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _PixelIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: _secondaryColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _primaryColor, width: 2),
        ),
        child: Center(
          child: Icon(
            icon,
            color: _primaryColor,
            size: 28,
          ),
        ),
      ),
    );
  }
}

// --- The Custom Start Cycle Pixel Button Widget (Animated Pulse) ---
class _StartCyclePixelButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const _StartCyclePixelButton({required this.text, required this.onPressed});

  @override
  State<_StartCyclePixelButton> createState() => _StartCyclePixelButtonState();
}

class _StartCyclePixelButtonState extends State<_StartCyclePixelButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: InkWell(
        onTap: widget.onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 60.0),
          decoration: BoxDecoration(
            color: _primaryColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _primaryColor, width: 2),
          ),
          child: Center(
            child: Text(
              widget.text,
              style: _pixelTextStyle.copyWith(
                fontSize: 24,
                color: _backgroundColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

