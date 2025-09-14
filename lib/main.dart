import 'package:flutter/material.dart';

void main() {
  runApp(const GestureApp());
}

class GestureApp extends StatelessWidget {
  const GestureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gesture Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const GestureHomePage(),
    );
  }
}

class GestureHomePage extends StatefulWidget {
  const GestureHomePage({super.key});

  @override
  State<GestureHomePage> createState() => _GestureHomePageState();
}

class _GestureHomePageState extends State<GestureHomePage> {
  String _message = "Попробуй жест";
  double _scale = 1.0;
  double _previousScale = 1.0;
  double _rotation = 0.0;
  int _gestureCount = 0;
  final List<String> _history = [];
  Color _backgroundColor = Colors.white;

  void _setMessage(String text) {
    setState(() {
      _message = text;
      _gestureCount++;
      _history.insert(0, text);
      if (_history.length > 5) {
        _history.removeLast();
      }
    });
  }

  void _handleSwipe(String direction, Color color) {
    setState(() {
      _message = direction;
      _gestureCount++;
      _backgroundColor = color;
      _history.insert(0, direction);
      if (_history.length > 5) {
        _history.removeLast();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        color: _backgroundColor,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Text(
                  "Всего жестов: $_gestureCount",
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () => _setMessage("Обычный тап"),
                  onDoubleTap: () => _setMessage("Двойной тап (комбо)"),
                  onLongPress: () => _setMessage("Долгое нажатие"),
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    height: 100,
                    color: Colors.green,
                    alignment: Alignment.center,
                    child: const Text(
                      "Тапы и долгое нажатие",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
                GestureDetector(
                  onPanUpdate: (details) {
                    if (details.delta.dx > 0) {
                      _handleSwipe("Свайп вправо", Colors.lightBlue.shade100);
                    } else if (details.delta.dx < 0) {
                      _handleSwipe("Свайп влево", Colors.pink.shade100);
                    } else if (details.delta.dy > 0) {
                      _handleSwipe("Свайп вниз", Colors.green.shade100);
                    } else if (details.delta.dy < 0) {
                      _handleSwipe("Свайп вверх", Colors.orange.shade100);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    height: 100,
                    color: Colors.orange,
                    alignment: Alignment.center,
                    child: const Text(
                      "Свайпы",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
                GestureDetector(
                  onScaleStart: (details) {
                    _previousScale = _scale;
                  },
                  onScaleUpdate: (details) {
                    setState(() {
                      _scale = _previousScale * details.scale;
                      _rotation = details.rotation;
                      _message =
                          "Масштаб: x${_scale.toStringAsFixed(2)}, Поворот: ${_rotation.toStringAsFixed(2)} рад";
                      _gestureCount++;
                      _history.insert(0, _message);
                      if (_history.length > 5) {
                        _history.removeLast();
                      }
                    });
                  },
                  onScaleEnd: (details) {
                    _previousScale = _scale;
                  },
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..scale(_scale)
                      ..rotateZ(_rotation),
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      height: 150,
                      color: Colors.blue,
                      alignment: Alignment.center,
                      child: const Text(
                        "Масштабирование и вращение",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 400),
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                  ),
                  child: Text(
                    _message,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "История последних жестов:",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      for (var item in _history)
                        Text(
                          "• $item",
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black87),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
