// lib/utils/calculator_logic.dart
class CalculatorLogic {
  String _currentInput = '0';
  String _operator = '';
  double _firstOperand = 0;
  bool _shouldReset = false;

  String get displayText => _currentInput;

  void input(String value) {
    if (_shouldReset) {
      _currentInput = '0';
      _shouldReset = false;
    }

    if (value == 'C') {
      _clear();
    } else if (value == '⌫') {
      _backspace();
    } else if (value == '.') {
      if (!_currentInput.contains('.')) {
        _currentInput += value;
      }
    } else if (_isOperator(value)) {
      _handleOperator(value);
    } else if (value == '=') {
      _calculate();
    } else {
      // Números
      if (_currentInput == '0') {
        _currentInput = value;
      } else {
        _currentInput += value;
      }
    }
  }

  bool _isOperator(String value) {
    return value == '+' || value == '-' || value == '×' || value == '÷';
  }

  void _handleOperator(String operator) {
    if (_operator.isEmpty) {
      _firstOperand = double.parse(_currentInput);
    } else {
      _calculate();
    }
    _operator = operator;
    _shouldReset = true;
  }

  void _calculate() {
    if (_operator.isEmpty) return;

    double secondOperand = double.parse(_currentInput);
    double result;

    switch (_operator) {
      case '+':
        result = _firstOperand + secondOperand;
        break;
      case '-':
        result = _firstOperand - secondOperand;
        break;
      case '×':
        result = _firstOperand * secondOperand;
        break;
      case '÷':
        if (secondOperand == 0) {
          _currentInput = 'Erro';
          _operator = '';
          return;
        }
        result = _firstOperand / secondOperand;
        break;
      default:
        return;
    }

    // Remove casas decimais desnecessárias (ex: 5.0 -> 5)
    if (result == result.roundToDouble()) {
      _currentInput = result.toInt().toString();
    } else {
      _currentInput = result.toString();
    }

    _operator = '';
    _shouldReset = true;
  }

  void _clear() {
    _currentInput = '0';
    _operator = '';
    _firstOperand = 0;
    _shouldReset = false;
  }

  void _backspace() {
    if (_currentInput.length > 1) {
      _currentInput = _currentInput.substring(0, _currentInput.length - 1);
    } else {
      _currentInput = '0';
    }
  }
}