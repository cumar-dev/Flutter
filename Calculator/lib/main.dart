import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

// Wuxuu noqday StatefulWidget si xogta u beddesho marka la taabto
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // ───────────── Xogta ─────────────
  String expression = ''; // sida: 9×9÷9
  String result = '0';
  bool justEvaluated = false;
  String history = ''; // sida: 7 × 6 =
  final List<String> ops = ['÷', '×', '−', '+'];

  // ───────────── Marka button la taabto ─────────────
  void onPressed(String t) {
    setState(() {
      if (t == 'C') {
        expression = '';
        result = '0';
        history = '';
        justEvaluated = false;
        return;
      }

      if (t == '⌫') {
        if (expression.isNotEmpty) {
          expression = expression.substring(0, expression.length - 1);
        }
        justEvaluated = false;
      } else if (t == '=') {
        if (expression.isNotEmpty) {
          final r = evaluate(expression);
          if (r == 'Error') {
            expression = '';
            result = 'Error';
            history = '';
          } else if (r != null) {
            history = '${pretty(expression)} =';
            expression = r;
            result = r;
          }
          justEvaluated = true;
        }
        return;
      } else if (t == '+/-') {
        toggleSign();
      } else if (t == '%') {
        percent();
      } else if (ops.contains(t)) {
        addOperator(t);
      } else {
        addDigit(t); // tirooyin iyo "."
      }

      updateResult();
    });
  }

  void addOperator(String op) {
    justEvaluated = false;
    if (expression.isEmpty) {
      if (op == '−') expression = '−';
      return;
    }
    final last = expression[expression.length - 1];
    if (ops.contains(last)) {
      if (expression.length == 1) return;
      expression = expression.substring(0, expression.length - 1) + op;
    } else {
      expression += op;
    }
  }

  void addDigit(String d) {
    if (justEvaluated) {
      expression = '';
      justEvaluated = false;
    }
    if (d == '.') {
      final current = expression.substring(lastNumberStart());
      if (current.contains('.')) return;
      if (current.isEmpty || current == '−') expression += '0';
    }
    expression += d;
  }

  // Meesha uu ka bilaabmo lambarka u dambeeya
  int lastNumberStart() {
    for (int i = expression.length - 1; i >= 0; i--) {
      if (ops.contains(expression[i])) {
        final isSign =
            expression[i] == '−' && (i == 0 || ops.contains(expression[i - 1]));
        return isSign ? i : i + 1;
      }
    }
    return 0;
  }

  void toggleSign() {
    if (expression.isEmpty) return;
    justEvaluated = false;
    final start = lastNumberStart();
    final seg = expression.substring(start);
    if (seg.isEmpty) return;
    final head = expression.substring(0, start);
    expression = seg.startsWith('−') ? head + seg.substring(1) : '$head−$seg';
  }

  void percent() {
    if (expression.isEmpty) return;
    justEvaluated = false;
    final start = lastNumberStart();
    final v = double.tryParse(expression.substring(start).replaceAll('−', '-'));
    if (v == null) return;
    expression =
        expression.substring(0, start) + format(v / 100).replaceAll('-', '−');
  }

  void updateResult() {
    if (expression.isEmpty) {
      result = '0';
      return;
    }
    final r = evaluate(expression);
    if (r != null) result = r;
  }

  // ───────────── Xisaabinta (× ÷ ka hor + −) ─────────────
  String? evaluate(String exp) {
    while (exp.isNotEmpty && ops.contains(exp[exp.length - 1])) {
      exp = exp.substring(0, exp.length - 1);
    }
    if (exp.isEmpty) return null;

    final nums = <double>[];
    final opList = <String>[];
    String cur = '';

    for (int i = 0; i < exp.length; i++) {
      final c = exp[i];
      if (ops.contains(c)) {
        final isSign = c == '−' && (i == 0 || ops.contains(exp[i - 1]));
        if (isSign) {
          cur += '-';
          continue;
        }
        final v = double.tryParse(cur);
        if (v == null) return null;
        nums.add(v);
        opList.add(c);
        cur = '';
      } else {
        cur += c;
      }
    }
    final last = double.tryParse(cur);
    if (last == null) return null;
    nums.add(last);

    final n2 = <double>[nums[0]];
    final o2 = <String>[];
    for (int i = 0; i < opList.length; i++) {
      final b = nums[i + 1];
      if (opList[i] == '×') {
        n2[n2.length - 1] *= b;
      } else if (opList[i] == '÷') {
        if (b == 0) return 'Error';
        n2[n2.length - 1] /= b;
      } else {
        o2.add(opList[i]);
        n2.add(b);
      }
    }

    double total = n2[0];
    for (int i = 0; i < o2.length; i++) {
      total = o2[i] == '+' ? total + n2[i + 1] : total - n2[i + 1];
    }
    return format(total);
  }

  String format(double v) {
    if (v == 0) return '0';
    if (v == v.roundToDouble() && v.abs() < 1e15) return v.toInt().toString();
    var s = v.toStringAsFixed(8);
    s = s.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    return s;
  }

  // Ku qor expression-ka si fiican: 7×6 -> 7 × 6
  String pretty(String e) {
    String out = '';
    for (int i = 0; i < e.length; i++) {
      final c = e[i];
      final isSign = c == '−' && (i == 0 || ops.contains(e[i - 1]));
      out += (ops.contains(c) && !isSign) ? ' $c ' : c;
    }
    return out.trim();
  }

  // Khadka yar ee kor ka muuqda
  String get smallLine {
    if (justEvaluated) return history; // 7 × 6 =
    if (expression == result) return ''; // hal lambar oo keliya
    return pretty(expression);
  }

  // ───────────── UI (Row iyo Column-kaagii hore) ─────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420, maxHeight: 820),
            child: Column(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    width: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            smallLine,
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 26,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            result,
                            style: TextStyle(
                              color: Colors.teal.shade600,
                              fontSize: 45,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Buttons
                Expanded(
                  flex: 3,
                  child: Container(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                ReusableBtn(
                                  text: "C",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("C"),
                                ),
                                ReusableBtn(
                                  text: "+/-",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("+/-"),
                                ),
                                ReusableBtn(
                                  text: "%",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("%"),
                                ),
                                ReusableBtn(
                                  text: "÷",
                                  bgColor: Colors.teal.shade700,
                                  onTap: () => onPressed("÷"),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                ReusableBtn(
                                  text: "7",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("7"),
                                ),
                                ReusableBtn(
                                  text: "8",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("8"),
                                ),
                                ReusableBtn(
                                  text: "9",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("9"),
                                ),
                                ReusableBtn(
                                  text: "×",
                                  bgColor: Colors.teal.shade700,
                                  onTap: () => onPressed("×"),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                ReusableBtn(
                                  text: "4",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("4"),
                                ),
                                ReusableBtn(
                                  text: "5",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("5"),
                                ),
                                ReusableBtn(
                                  text: "6",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("6"),
                                ),
                                ReusableBtn(
                                  text: "−",
                                  bgColor: Colors.teal.shade700,
                                  onTap: () => onPressed("−"),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                ReusableBtn(
                                  text: "1",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("1"),
                                ),
                                ReusableBtn(
                                  text: "2",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("2"),
                                ),
                                ReusableBtn(
                                  text: "3",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("3"),
                                ),
                                ReusableBtn(
                                  text: "+",
                                  bgColor: Colors.teal.shade700,
                                  onTap: () => onPressed("+"),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                ReusableBtn(
                                  text: ".",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("."),
                                ),
                                ReusableBtn(
                                  text: "0",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("0"),
                                ),
                                ReusableBtn(
                                  text: "⌫",
                                  bgColor: Colors.teal.shade300,
                                  onTap: () => onPressed("⌫"),
                                ),
                                ReusableBtn(
                                  text: "=",
                                  bgColor: Colors.teal.shade700,
                                  onTap: () => onPressed("="),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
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

class ReusableBtn extends StatelessWidget {
  final Color bgColor;
  final String text;
  final VoidCallback onTap; // cusub: waxa dhaca marka la taabto

  const ReusableBtn({
    super.key,
    required this.text,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),
        ),
      ),
    );
  }
}