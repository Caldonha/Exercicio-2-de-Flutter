import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:html' as html;
import 'package:js/js_util.dart' as js_util;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador Inteligente',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: Colors.lightBlue[100],
      ),
      home: const MyHomePage(title: 'Contador Inteligente'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _count = 0;
  bool _shown100 = false;

  void _setCount(int value) {
    final clamped = value < 0 ? 0 : value;
    setState(() {
      _count = clamped;
    });
    _handleMilestones();
  }

  void _inc(int by) => _setCount(_count + by);
  void _dec(int by) => _setCount(_count - by);
  void _reset() {
    _shown100 = false;
    _setCount(0);
  }

  void _handleMilestones() {
    if (_count == 100 && !_shown100) {
      _shown100 = true;
      _showSpecialMessage();
    }
    if (_count == 10 || _count == 50 || _count == 100) {
      _vibrate();
      _showMilestoneSnack('Marco atingido: $_count');
    }
  }

  void _vibrate() {
    try {
      if (kIsWeb) {
        // Usa interop JS para chamar navigator.vibrate no Web
        js_util.callMethod(html.window.navigator, 'vibrate', [200]);
      }
    } catch (_) {
      // Ignora caso a API não esteja disponível
    }
  }

  void _showMilestoneSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(milliseconds: 800)),
    );
  }

  void _showSpecialMessage() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Parabéns!'),
        content: const Text('Você atingiu 100 no contador!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  Color _valueColor() => _count > 0 ? Colors.green.shade700 : Colors.red.shade600;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                '$_count',
                style: TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                  color: _valueColor(),
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 14,
                runSpacing: 14,
                alignment: WrapAlignment.center,
                children: [
                  _FancyButton(
                    label: '+1',
                    icon: Icons.add_rounded,
                    color: const Color(0xFF1976D2),
                    onTap: () => _inc(1),
                  ),
                  _FancyButton(
                    label: '-1',
                    icon: Icons.remove_rounded,
                    color: const Color(0xFFD32F2F),
                    onTap: () => _dec(1),
                  ),
                  _FancyButton(
                    label: '+5',
                    icon: Icons.add_rounded,
                    color: const Color(0xFF7C4DFF),
                    onTap: () => _inc(5),
                  ),
                  _FancyButton(
                    label: '-5',
                    icon: Icons.remove_rounded,
                    color: const Color(0xFFFF7043),
                    onTap: () => _dec(5),
                  ),
                  _FancyButton(
                    label: 'Reset',
                    icon: Icons.restart_alt,
                    color: const Color(0xFF455A64),
                    onTap: _reset,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimatedActionButton extends StatefulWidget {
  const AnimatedActionButton({super.key, required this.onPressed, required this.label});

  final VoidCallback onPressed;
  final String label;

  @override
  State<AnimatedActionButton> createState() => _AnimatedActionButtonState();
}

// Botão estilizado e chamativo usado nos controles do contador
class _FancyButton extends StatefulWidget {
  const _FancyButton({required this.label, required this.icon, required this.color, required this.onTap});
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  State<_FancyButton> createState() => _FancyButtonState();
}

class _FancyButtonState extends State<_FancyButton> {
  bool _hover = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final base = widget.color;
    Color _shade(Color c, double amount) {
      final hsl = HSLColor.fromColor(c);
      final light = (hsl.lightness + amount).clamp(0.0, 1.0);
      return hsl.withLightness(light).toColor();
    }

    final gradient = LinearGradient(
      colors: [_shade(base, 0.10), _shade(base, -0.06)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.98 : (_hover ? 1.03 : 1.0),
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onTap,
              borderRadius: BorderRadius.circular(22),
              splashColor: Colors.white.withOpacity(0.25),
              highlightColor: Colors.white.withOpacity(0.15),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 120, minHeight: 48),
                child: Ink(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: gradient,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(_hover ? 0.26 : 0.18),
                        blurRadius: _hover ? 16 : 10,
                        offset: Offset(0, _hover ? 7 : 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(widget.icon, size: 16, color: Colors.white),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        widget.label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedActionButtonState extends State<AnimatedActionButton> {
  bool _hovering = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? 0.97 : (_hovering ? 1.03 : 1.0),
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF64B5F6), Color(0xFF1976D2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(_hovering ? 0.20 : 0.12),
                  blurRadius: _hovering ? 16 : 10,
                  offset: Offset(0, _hovering ? 6 : 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome, color: Colors.white.withOpacity(0.95)),
                const SizedBox(width: 8),
                Text(
                  widget.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}