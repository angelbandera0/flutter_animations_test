import 'package:flutter/material.dart';

class PlaygroundScreen extends StatefulWidget {
  const PlaygroundScreen({super.key});

  @override
  State<PlaygroundScreen> createState() => _PlaygroundScreenState();
}

class _PlaygroundScreenState extends State<PlaygroundScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  int _durationMs = 800;
  double _targetScale = 2.0;
  double _targetRotation = 1.0;
  Color _startColor = Colors.blue;
  Color _endColor = const Color(0xFF9C27B0);
  int _curveIndex = 2;
  bool _repeat = false;
  bool _reverse = false;

  final List<MapEntry<String, Curve>> _curves = [
    MapEntry('linear', Curves.linear),
    MapEntry('easeIn', Curves.easeIn),
    MapEntry('easeInOut', Curves.easeInOut),
    MapEntry('easeOut', Curves.easeOut),
    MapEntry('bounceOut', Curves.bounceOut),
    MapEntry('elasticOut', Curves.elasticOut),
    MapEntry('easeInBack', Curves.easeInBack),
    MapEntry('easeOutBack', Curves.easeOutBack),
  ];

  final List<MapEntry<String, Color>> _colorOptions = [
    MapEntry('Azul', Colors.blue),
    MapEntry('Morado', const Color(0xFF6C63FF)),
    MapEntry('Rosa', const Color(0xFFE91E63)),
    MapEntry('Verde', Colors.teal),
    MapEntry('Naranja', Colors.orange),
    MapEntry('Rojo', Colors.red),
  ];

  late Animation<double> _scale;
  late Animation<double> _rotation;
  late Animation<Color?> _color;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: _durationMs),
    );
    _rebuildAnimations();
  }

  void _rebuildAnimations() {
    final curved = CurvedAnimation(
      parent: _ctrl,
      curve: _curves[_curveIndex].value,
    );
    _scale = Tween<double>(begin: 1.0, end: _targetScale).animate(curved);
    _rotation = Tween<double>(
      begin: 0,
      end: _targetRotation * 3.14159,
    ).animate(curved);
    _color = ColorTween(begin: _startColor, end: _endColor).animate(curved);
  }

  void _play() {
    _ctrl.duration = Duration(milliseconds: _durationMs);
    _rebuildAnimations();
    _ctrl.stop();
    _ctrl.reset();
    if (_repeat) {
      _ctrl.repeat(reverse: _reverse);
    } else {
      _ctrl.forward();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Icon(Icons.tune, color: Color(0xFF6C63FF), size: 20),
              const SizedBox(width: 8),
              const Text(
                'Playground',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: _play,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.play_arrow_rounded,
                          color: Colors.white, size: 16),
                      SizedBox(width: 4),
                      Text('Animar',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _buildPreview(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSection('⏱  Duración', _buildDurationControl()),
                _buildSection('📐 Escala destino', _buildScaleControl()),
                _buildSection('🔄 Rotación destino', _buildRotationControl()),
                _buildSection('🎨 Color inicio', _buildColorPicker(true)),
                _buildSection('🎨 Color final', _buildColorPicker(false)),
                _buildSection('〰  Curva de animación', _buildCurvePicker()),
                _buildSection('🔁 Reproducción', _buildRepeatOptions()),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPreview() {
    return Container(
      height: 160,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Center(
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (_, child) => Transform.rotate(
            angle: _rotation.value,
            child: Transform.scale(
              scale: _scale.value,
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: _color.value ?? Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: (_color.value ?? Colors.blue).withOpacity(0.5),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: const Icon(Icons.animation,
                    color: Colors.white, size: 26),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            )),
        const SizedBox(height: 8),
        content,
        const SizedBox(height: 18),
      ],
    );
  }

  Widget _buildDurationControl() {
    return Row(
      children: [
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFF6C63FF),
              inactiveTrackColor: Colors.white12,
              thumbColor: const Color(0xFF6C63FF),
              overlayColor: const Color(0xFF6C63FF).withOpacity(0.2),
            ),
            child: Slider(
              value: _durationMs.toDouble(),
              min: 200,
              max: 3000,
              divisions: 28,
              onChanged: (v) => setState(() => _durationMs = v.round()),
            ),
          ),
        ),
        SizedBox(
          width: 58,
          child: Text('${_durationMs}ms',
              style: const TextStyle(
                  color: Color(0xFF6C63FF),
                  fontSize: 12,
                  fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }

  Widget _buildScaleControl() {
    return Row(
      children: [
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFFE91E63),
              inactiveTrackColor: Colors.white12,
              thumbColor: const Color(0xFFE91E63),
              overlayColor: const Color(0xFFE91E63).withOpacity(0.2),
            ),
            child: Slider(
              value: _targetScale,
              min: 0.5,
              max: 4.0,
              divisions: 35,
              onChanged: (v) => setState(() => _targetScale = v),
            ),
          ),
        ),
        SizedBox(
          width: 48,
          child: Text('×${_targetScale.toStringAsFixed(1)}',
              style: const TextStyle(
                  color: Color(0xFFE91E63),
                  fontSize: 12,
                  fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }

  Widget _buildRotationControl() {
    return Row(
      children: [
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFF4CAF50),
              inactiveTrackColor: Colors.white12,
              thumbColor: const Color(0xFF4CAF50),
              overlayColor: const Color(0xFF4CAF50).withOpacity(0.2),
            ),
            child: Slider(
              value: _targetRotation,
              min: 0,
              max: 4.0,
              divisions: 16,
              onChanged: (v) => setState(() => _targetRotation = v),
            ),
          ),
        ),
        SizedBox(
          width: 48,
          child: Text('${_targetRotation.toStringAsFixed(1)}π',
              style: const TextStyle(
                  color: Color(0xFF4CAF50),
                  fontSize: 12,
                  fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }

  Widget _buildColorPicker(bool isStart) {
    final selectedColor = isStart ? _startColor : _endColor;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _colorOptions.map((entry) {
        final isSelected = selectedColor.value == entry.value.value;
        return GestureDetector(
          onTap: () => setState(() {
            if (isStart) {
              _startColor = entry.value;
            } else {
              _endColor = entry.value;
            }
          }),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: entry.value,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 2.5,
              ),
              boxShadow: isSelected
                  ? [BoxShadow(color: entry.value.withOpacity(0.5), blurRadius: 8)]
                  : null,
            ),
            child: isSelected
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : null,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCurvePicker() {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: _curves.asMap().entries.map((e) {
        final isSelected = e.key == _curveIndex;
        return GestureDetector(
          onTap: () => setState(() => _curveIndex = e.key),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF6C63FF).withOpacity(0.2)
                  : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF6C63FF).withOpacity(0.6)
                    : Colors.white12,
              ),
            ),
            child: Text(
              e.value.key,
              style: TextStyle(
                color: isSelected ? const Color(0xFF6C63FF) : Colors.white54,
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                fontFamily: 'monospace',
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRepeatOptions() {
    return Row(
      children: [
        _buildToggle('Repetir', _repeat, (v) => setState(() => _repeat = v)),
        const SizedBox(width: 12),
        _buildToggle('Reversa', _reverse, (v) => setState(() => _reverse = v),
            enabled: _repeat),
      ],
    );
  }

  Widget _buildToggle(String label, bool value, ValueChanged<bool> onChanged,
      {bool enabled = true}) {
    return Opacity(
      opacity: enabled ? 1.0 : 0.4,
      child: Row(
        children: [
          Switch(
            value: value,
            onChanged: enabled ? onChanged : null,
            activeColor: const Color(0xFF6C63FF),
            inactiveThumbColor: Colors.white38,
            inactiveTrackColor: Colors.white12,
          ),
          Text(label,
              style: const TextStyle(color: Colors.white60, fontSize: 13)),
        ],
      ),
    );
  }
}
