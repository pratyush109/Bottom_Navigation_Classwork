
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {

  // Controllers
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  // Variables
  String? result;

  final _gap = const SizedBox(height: 8);
  final _globalKey = GlobalKey<FormState>();

  // Calculation
  void calculate(String operator) {

    if (!_globalKey.currentState!.validate()) return;

    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());

    double? answer;

    // Business Logic
    if (operator == '+') {
      answer = first + second;
    } else if (operator == '-') {
      answer = first - second;
    } else if (operator == '*') {
      answer = first * second;
    } else if (operator == '/') {
      if (second == 0) {
        answer = null;
      } else {
        answer = first / second;
      }
    }

    setState(() {
      if (operator == '/' && second == 0) {
        result = "Cannot divide by zero";
      } else if (answer == null) {
        result = "Unknown Operator";
      } else {
        result = "$answer";
      }
    });
  }

  // Dispose controllers
  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        color: Colors.amber,
        child: Form(
          key: _globalKey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                children: [

                  const Text(
                    "Arithmetic Operation",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  _gap,

                  // First number
                  MyTextFormFieldWidget(
                    controller: firstController,
                    labelText: "Enter first no.",
                    errorText: "Please enter first no.",
                  ),

                  _gap,

                  // Second number
                  MyTextFormFieldWidget(
                    controller: secondController,
                    labelText: "Enter second no.",
                    errorText: "Please enter second no.",
                  ),

                  _gap,

                  // Addition
                  MyButtonWidget(
                    text: "Add",
                    onPressed: () => calculate('+'),
                  ),

                  _gap,

                  // Subtraction
                  MyButtonWidget(
                    text: "Subtract",
                    onPressed: () => calculate('-'),
                  ),

                  _gap,

                  // Multiplication
                  MyButtonWidget(
                    text: "Multiply",
                    onPressed: () => calculate('*'),
                  ),

                  _gap,

                  // Division
                  MyButtonWidget(
                    text: "Division",
                    onPressed: () => calculate('/'),
                  ),

                  _gap,

                  // Result
                  Text(
                    result ?? "Result will appear here",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Reusable Button Widget
class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 5,
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}

// Reusable Text Form Field Widget
class MyTextFormFieldWidget extends StatelessWidget {
  const MyTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
      ),
      validator: (value) => value == null || value.trim().isEmpty
          ? errorText
          : null,
    );
  }
}
