import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ModernCalculator(),
    );
  }
}

class ModernCalculator extends StatefulWidget {
  @override
  _ModernCalculatorState createState() => _ModernCalculatorState();
}

class _ModernCalculatorState extends State<ModernCalculator> {
  String display = "0";
  String operand = "";
  double num1 = 0;
  double num2 = 0;

  void buttonPressed(String value) {
    setState(() {
      // Jika angka ditekan
      if ("0123456789".contains(value)) {
        if (display == "0") {
          display = value;
        } else {
          display += value;
        }
      }

      // Jika operator ditekan
      else if ("+-*/".contains(value)) {
        num1 = double.tryParse(display) ?? 0;
        operand = value;
        display = "0";
      }

      // Tombol clear
      else if (value == "C") {
        display = "0";
        operand = "";
        num1 = 0;
        num2 = 0;
      }

      // Tombol sama dengan
      else if (value == "=") {
        num2 = double.tryParse(display) ?? 0;

        if (operand == "+") display = "${num1 + num2}";
        if (operand == "-") display = "${num1 - num2}";
        if (operand == "*") display = "${num1 * num2}";
        if (operand == "/") {
          display = num2 == 0 ? "Error" : "${num1 / num2}";
        }

        operand = "";
      }
    });
  }

  Widget calcButton(String text, {Color color = const Color(0xff333333)}) {
    return GestureDetector(
      onTap: () => buttonPressed(text),
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Display hasil
            Container(
              padding: const EdgeInsets.all(30),
              alignment: Alignment.centerRight,
              child: Text(
                display,
                style: const TextStyle(
                  fontSize: 60,
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Grid tombol
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(10),
                child: GridView.count(
                  crossAxisCount: 4,
                  childAspectRatio: 1.1,
                  children: [
                    calcButton("7"),
                    calcButton("8"),
                    calcButton("9"),
                    calcButton("/", color: Colors.orange),

                    calcButton("4"),
                    calcButton("5"),
                    calcButton("6"),
                    calcButton("*", color: Colors.orange),

                    calcButton("1"),
                    calcButton("2"),
                    calcButton("3"),
                    calcButton("-", color: Colors.orange),

                    calcButton("C", color: Colors.red),
                    calcButton("0"),
                    calcButton("=", color: Colors.green),
                    calcButton("+", color: Colors.orange),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
