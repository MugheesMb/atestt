import 'dart:math';
import 'package:flutter/material.dart';

class FoodWheelScreen extends StatefulWidget {
  const FoodWheelScreen({Key? key}) : super(key: key);

  @override
  State<FoodWheelScreen> createState() => _FoodWheelScreenState();
}

class _FoodWheelScreenState extends State<FoodWheelScreen> {
  final GlobalKey<_FoodWheelState> _wheelKey = GlobalKey<_FoodWheelState>();
  String _selectedRestaurant = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Center(
              child: SizedBox(
                width: 300,
                height: 350,
                child: FoodWheel(
                  key: _wheelKey,
                  onSpinStart: () {
                    setState(() => _selectedRestaurant = '');
                  },
                  onSpinEnd: (index) {
                    setState(() {
                      _selectedRestaurant = 'Restaurant ${index + 1}';
                    });
                    print('Selected: Restaurant ${index + 1}');
                  },
                ),
              ),
            ),
          ),
          // External Spin Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                if (_selectedRestaurant.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Text(
                      'Selected: $_selectedRestaurant',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ElevatedButton(
                  onPressed: () {
                    _wheelKey.currentState?.spin();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF9800),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                  ),
                  child: const Text(
                    'SPIN',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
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

class FoodWheel extends StatefulWidget {
  final VoidCallback? onSpinStart;
  final Function(int)? onSpinEnd;

  const FoodWheel({Key? key, this.onSpinStart, this.onSpinEnd})
    : super(key: key);

  @override
  State<FoodWheel> createState() => _FoodWheelState();
}

class _FoodWheelState extends State<FoodWheel>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _rotationAnimation;
  double _currentRotation = 0;

  // Public method to spin from external button
  void spin() {
    _spinWheel();
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    );
    // Initialize rotation animation
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 0,
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _spinWheel() {
    widget.onSpinStart?.call();

    final random = Random();
    // Generate random rotation between 5 to 10 full rotations + random offset
    final randomSpins = 5 + random.nextDouble() * 5;
    final randomOffset = random.nextDouble() * 2 * pi;
    final totalRotation = (randomSpins * 2 * pi) + randomOffset;

    _rotationAnimation =
        Tween<double>(
          begin: _currentRotation,
          end: _currentRotation + totalRotation,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.decelerate,
          ),
        );

    _animationController.forward(from: 0.0).then((_) {
      setState(() {
        _currentRotation = _currentRotation + totalRotation;
      });

      // Calculate which segment is at the pointer (top)
      final normalizedRotation = _currentRotation % (2 * pi);
      final segmentCount = 6;
      final anglePerSegment = (2 * pi) / segmentCount;
      // Add pi/2 because pointer is at top (we need to offset by 90 degrees)
      final selectedIndex =
          ((pi / 2 - normalizedRotation) / anglePerSegment).round() %
          segmentCount;

      widget.onSpinEnd?.call(selectedIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _spinWheel,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Aesthetic pointer at the top
          Positioned(
            top: -50,
            child: CustomPaint(
              size: const Size(60, 70),
              painter: PointerPainter(),
            ),
          ),
          // Animated wheel
          AnimatedBuilder(
            animation: _rotationAnimation,
            builder: (context, child) {
              return Transform.rotate(
                angle: _rotationAnimation.value,
                child: CustomPaint(
                  size: const Size(320, 320),
                  painter: WheelPainter(),
                ),
              );
            },
          ),
          // Center circle with gradient
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [Colors.white, Colors.grey[300]!],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
          ),
          // Inner circle
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black87,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 5,
                  // inset: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PointerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFF9800)
      ..style = PaintingStyle.fill;

    // Draw outer shadow/glow
    canvas.drawCircle(
      Offset(size.width / 2, size.height * 0.6),
      20,
      Paint()
        ..color = const Color(0xFFFF9800).withOpacity(0.3)
        ..style = PaintingStyle.fill,
    );

    // Draw pointer triangle - tip at BOTTOM pointing down
    final path = Path();
    path.moveTo(size.width / 2 - 18, 5); // Top left
    path.lineTo(size.width / 2 + 18, 5); // Top right
    path.lineTo(
      size.width / 2,
      size.height - 5,
    ); // Bottom point (tip pointing down)
    path.close();

    canvas.drawPath(path, paint);

    // Draw white border
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(PointerPainter oldDelegate) => false;
}

class WheelPainter extends CustomPainter {
  final List<String> segments = [
    'Restaurant 1',
    '2 Restaurant',
    'Restaurant 3',
    'Restaurant 4',
    'Restaurant 5',
    'Restaurant 6',
  ];

  final List<Color> colors = [
    const Color(0xFFFF9800), // Bright Orange
    const Color(0xFFFFA500), // Orange
    const Color(0xFFFFC107), // Amber/Yellow
    const Color(0xFFFFB74D), // Light Orange
    const Color(0xFFFF8C00), // Dark Orange
    const Color(0xFFFFA500), // Orange
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final paint = Paint();
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    // Draw outer shadow/glow
    paint.color = Colors.black.withOpacity(0.3);
    paint.maskFilter = const MaskFilter.blur(BlurStyle.outer, 15);
    canvas.drawCircle(center, radius, paint);

    final segmentCount = segments.length;
    final anglePerSegment = (2 * pi) / segmentCount;

    for (int i = 0; i < segmentCount; i++) {
      // Draw segment
      paint.style = PaintingStyle.fill;
      paint.color = colors[i];
      paint.maskFilter = null;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        (i * anglePerSegment) - (pi / 2),
        anglePerSegment,
        true,
        paint,
      );

      // Draw segment border
      paint.style = PaintingStyle.stroke;
      paint.color = Colors.white;
      paint.strokeWidth = 2;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        (i * anglePerSegment) - (pi / 2),
        anglePerSegment,
        true,
        paint,
      );

      // Draw text
      final angle = (i * anglePerSegment) + (anglePerSegment / 2) - (pi / 2);
      final textRadius = radius * 0.68;
      final textOffset = Offset(
        center.dx + textRadius * cos(angle),
        center.dy + textRadius * sin(angle),
      );

      textPainter.text = TextSpan(
        text: segments[i],
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      );
      textPainter.layout();

      // Rotate text to match segment angle
      canvas.save();
      canvas.translate(textOffset.dx, textOffset.dy);
      canvas.rotate(angle + (pi / 2));
      textPainter.paint(
        canvas,
        Offset(-textPainter.width / 2, -textPainter.height / 2),
      );
      canvas.restore();
    }

    // Draw outer border with glow
    paint.color = Colors.white;
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(WheelPainter oldDelegate) => false;
}
