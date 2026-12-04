import 'package:material_ui/material_ui.dart';

const Color _purple = Color(0xFF7E57C2);
const Color _purpleDark = Color(0xFF4A148C);
const Color _purpleLight = Color(0xFFEDE4FB);
const Color _appBarColor = Color(0xFFE1D5F7);
const Color _grey = Color(0xFF6B6578);

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _secondController = TextEditingController();

  String _operation = '';
  String _result = '0';
  String _error = '';

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  double? _parse(String text) {
    return double.tryParse(text.trim().replaceAll(',', '.'));
  }

  String _format(double value) {
    if (value.abs() >= 1e15) {
      return value.toString();
    }
    final double rounded = double.parse(value.toStringAsFixed(10));
    if (rounded == rounded.roundToDouble()) {
      return rounded.toInt().toString();
    }
    return rounded.toString();
  }

  void _calculate(String operation) {
    final String firstText = _firstController.text.trim();
    final String secondText = _secondController.text.trim();

    if (firstText.isEmpty || secondText.isEmpty) {
      _showError(operation, 'Заполните оба поля');
      return;
    }

    final double? first = _parse(firstText);
    final double? second = _parse(secondText);

    if (first == null || second == null) {
      _showError(operation, 'Введите корректные числа');
      return;
    }

    if (operation == '÷' && second == 0) {
      _showError(operation, 'На ноль делить нельзя');
      return;
    }

    double result = 0;
    if (operation == '+') {
      result = first + second;
    } else if (operation == '−') {
      result = first - second;
    } else if (operation == '×') {
      result = first * second;
    } else if (operation == '÷') {
      result = first / second;
    }

    setState(() {
      _operation = operation;
      _result = _format(result);
      _error = '';
    });
  }

  void _showError(String operation, String message) {
    setState(() {
      _operation = operation;
      _error = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: _appBarColor,
        surfaceTintColor: _appBarColor,
        leading: const Icon(Icons.arrow_back),
        title: const Text(
          'Калькулятор',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildField('Первое число', _firstController),
            const SizedBox(height: 20),
            _buildField('Второе число', _secondController),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(child: _buildButton('+', Icons.add)),
                const SizedBox(width: 12),
                Expanded(child: _buildButton('−', Icons.remove)),
                const SizedBox(width: 12),
                Expanded(child: _buildButton('×', Icons.close)),
                const SizedBox(width: 12),
                Expanded(child: _buildButton('÷', null)),
              ],
            ),
            const SizedBox(height: 28),
            _buildResult(),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 8),
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, color: _grey),
          ),
        ),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          style: const TextStyle(fontSize: 20),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _purple, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildButton(String operation, IconData? icon) {
    final bool isSelected = _operation == operation;
    final Color color = isSelected ? Colors.white : _purple;

    return SizedBox(
      height: 64,
      child: ElevatedButton(
        onPressed: () => _calculate(operation),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? _purple : _purpleLight,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: icon == null
            ? Text(operation, style: TextStyle(fontSize: 34, color: color))
            : Icon(icon, size: 32, color: color),
      ),
    );
  }

  Widget _buildResult() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: _purpleLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text('Результат', style: TextStyle(fontSize: 18, color: _grey)),
          const SizedBox(height: 8),
          if (_error.isEmpty)
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                _result,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: _purpleDark,
                ),
              ),
            )
          else
            Text(
              _error,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, color: Colors.red),
            ),
        ],
      ),
    );
  }
}
