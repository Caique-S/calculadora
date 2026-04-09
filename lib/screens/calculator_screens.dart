// lib/screens/calculator_screen.dart
import 'package:flutter/material.dart';
import 'package:calculadora/utils/calculator_logic.dart';
import 'package:calculadora/widgets/calculator_button.dart';
import 'package:calculadora/widgets/display_area.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorLogic _logic = CalculatorLogic();

  void _onButtonPressed(String value) {
    setState(() {
      _logic.input(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Display ocupa o espaço restante no topo
            Expanded(
              flex: 2,
              child: DisplayArea(text: _logic.displayText),
            ),
            // Grade de botões
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.count(
                  crossAxisCount: 4,
                  childAspectRatio: 1.0,
                  children: [
                    // Linha 1
                    CalculatorButton(
                      label: 'C',
                      onTap: () => _onButtonPressed('C'),
                      backgroundColor: Colors.grey.shade800,
                    ),
                    CalculatorButton(
                      label: '⌫',
                      onTap: () => _onButtonPressed('⌫'),
                      backgroundColor: Colors.grey.shade800,
                    ),
                    CalculatorButton(
                      label: '%',
                      onTap: () {}, // Não implementado
                      backgroundColor: Colors.grey.shade800,
                    ),
                    CalculatorButton(
                      label: '÷',
                      onTap: () => _onButtonPressed('÷'),
                      backgroundColor: Colors.orangeAccent,
                    ),
                    // Linha 2
                    CalculatorButton(label: '7', onTap: () => _onButtonPressed('7')),
                    CalculatorButton(label: '8', onTap: () => _onButtonPressed('8')),
                    CalculatorButton(label: '9', onTap: () => _onButtonPressed('9')),
                    CalculatorButton(
                      label: '×',
                      onTap: () => _onButtonPressed('×'),
                      backgroundColor: Colors.orangeAccent,
                    ),
                    // Linha 3
                    CalculatorButton(label: '4', onTap: () => _onButtonPressed('4')),
                    CalculatorButton(label: '5', onTap: () => _onButtonPressed('5')),
                    CalculatorButton(label: '6', onTap: () => _onButtonPressed('6')),
                    CalculatorButton(
                      label: '-',
                      onTap: () => _onButtonPressed('-'),
                      backgroundColor: Colors.orangeAccent,
                    ),
                    // Linha 4
                    CalculatorButton(label: '1', onTap: () => _onButtonPressed('1')),
                    CalculatorButton(label: '2', onTap: () => _onButtonPressed('2')),
                    CalculatorButton(label: '3', onTap: () => _onButtonPressed('3')),
                    CalculatorButton(
                      label: '+',
                      onTap: () => _onButtonPressed('+'),
                      backgroundColor: Colors.orangeAccent,
                    ),
                    // Linha 5
                    CalculatorButton(
                      label: '0',
                      onTap: () => _onButtonPressed('0'),
                      // Botão 0 ocupa 2 colunas
                    ),
                    CalculatorButton(label: '.', onTap: () => _onButtonPressed('.')),
                    CalculatorButton(
                      label: '=',
                      onTap: () => _onButtonPressed('='),
                      backgroundColor: Colors.orangeAccent,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}