import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      home: CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  @override
  _CalculatorHomeState createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String userInput = '';
  String result = '0';

  final List<String> buttons = [
    'C',
    'DEL',
    '%',
    '/',
    '7',
    '8',
    '9',
    '*',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '0',
    '.',
    '=',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //   leading: IconButton(onPressed: () {}, icon: Icon(Icons.double_arrow_sharp)),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return CalculatorHome();
                  },
                ),
              );
            },
            icon: Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return CalculatorHome();
                  },
                ),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
        title: Text("Calc"),
      ),

      backgroundColor: Colors.black,
      body: Column(
        children: <Widget>[
          Expanded(
            child: Container(
              padding: EdgeInsets.all(24),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    userInput,
                    style: TextStyle(fontSize: 24, color: Colors.white70),
                  ),
                  SizedBox(height: 10),
                  Text(
                    result,
                    style: TextStyle(fontSize: 48, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.all(12),
              child: GridView.builder(
                itemCount: buttons.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return buildButton(buttons[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(String buttonText) {
    Color buttonColor;
    if (buttonText == '=' || buttonText == 'C' || buttonText == 'DEL') {
      buttonColor = Colors.orangeAccent;
    } else if ('%/*-+'.contains(buttonText)) {
      buttonColor = Colors.blueAccent;
    } else {
      buttonColor = Colors.grey[850]!;
    }

    return ElevatedButton(
      onPressed: () => handleButtonPress(buttonText),
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.all(22),
      ),
      child: Text(
        buttonText,
        style: TextStyle(fontSize: 24, color: Colors.white),
      ),
    );
  }

  void handleButtonPress(String text) {
    setState(() {
      if (text == 'C') {
        userInput = '';
        result = '0';
      } else if (text == 'DEL') {
        if (userInput.isNotEmpty) {
          userInput = userInput.substring(0, userInput.length - 1);
        }
      } else if (text == '=') {
      } else {
        userInput += text;
        calculateResult();
      }
    });
  }

  // void calculateResult() {
  //   try {
  //     Parser p = Parser();
  //     Expression exp = p.parse(
  //       userInput.replaceAll('×', '*').replaceAll('÷', '/'),
  //     );
  //     ContextModel cm = ContextModel();
  //     double eval = exp.evaluate(EvaluationType.REAL, cm);
  //     result = eval.toString();
  //   } catch (e) {
  //     result = 'Error';
  //   }
  // }

    void calculateResult() {
    try {
      String finalInput = userInput;

      if (finalInput.isEmpty ||
          finalInput.endsWith('+') ||
          finalInput.endsWith('-') ||
          finalInput.endsWith('*') ||
          finalInput.endsWith('/') ||
          finalInput.endsWith('%')) {
        result = '0';
        return;
      }

      finalInput = finalInput.replaceAll('%', '/100');

      Parser p = Parser();
      Expression exp = p.parse(finalInput);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      result = eval.toString();
    } catch (e) {
      result = 'Error';
    }
  }
}


// import 'package:flutter/material.dart';
// import 'package:math_expressions/math_expressions.dart';

// void main() {
//   runApp(CalculatorApp());
// }

// class CalculatorApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Calculator',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(primarySwatch: Colors.blueGrey),
//       home: CalculatorHome(),
//     );
//   }
// }

// class CalculatorHome extends StatefulWidget {
//   @override
//   _CalculatorHomeState createState() => _CalculatorHomeState();
// }

// class _CalculatorHomeState extends State<CalculatorHome> {
//   String userInput = '';
//   String result = '0';

//   final List<String> buttons = [
//     'C', 'DEL', '%', '/',
//     '7', '8', '9', '*',
//     '4', '5', '6', '-',
//     '1', '2', '3', '+',
//     '0', '.', '=', 
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Calc"),
//         actions: [
//           IconButton(
//             onPressed: () {},
//             icon: Icon(Icons.settings),
//           ),
//           IconButton(
//             onPressed: () {},
//             icon: Icon(Icons.search),
//           ),
//         ],
//       ),
//       backgroundColor: Colors.black,
//       body: Column(
//         children: <Widget>[
//           Expanded(
//             child: Container(
//               padding: EdgeInsets.all(24),
//               alignment: Alignment.bottomRight,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Text(
//                     userInput,
//                     style: TextStyle(fontSize: 24, color: Colors.white70),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     result,
//                     style: TextStyle(fontSize: 48, color: Colors.white),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Expanded(
//             flex: 2,
//             child: Container(
//               padding: EdgeInsets.all(12),
//               child: GridView.builder(
//                 itemCount: buttons.length,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 4,
//                   mainAxisSpacing: 12,
//                   crossAxisSpacing: 12,
//                 ),
//                 itemBuilder: (BuildContext context, int index) {
//                   return buildButton(buttons[index]);
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildButton(String buttonText) {
//     Color buttonColor;
//     if (buttonText == '=' || buttonText == 'C' || buttonText == 'DEL') {
//       buttonColor = Colors.orangeAccent;
//     } else if ('%/*-+'.contains(buttonText)) {
//       buttonColor = Colors.blueAccent;
//     } else {
//       buttonColor = Colors.grey[850]!;
//     }

//     return ElevatedButton(
//       onPressed: () => handleButtonPress(buttonText),
//       style: ElevatedButton.styleFrom(
//         backgroundColor: buttonColor,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         padding: EdgeInsets.all(22),
//       ),
//       child: Text(
//         buttonText,
//         style: TextStyle(fontSize: 24, color: Colors.white),
//       ),
//     );
//   }

//   void handleButtonPress(String text) {
//     setState(() {
//       if (text == 'C') {
//         userInput = '';
//         result = '0';
//       } else if (text == 'DEL') {
//         if (userInput.isNotEmpty) {
//           userInput = userInput.substring(0, userInput.length - 1);
//           calculateResult(); 
//         }
//       } else if (text == '=') {
      
//       } else {
//         userInput += text;
//         calculateResult(); 
//       }
//     });
//   }

//   void calculateResult() {
//     try {
//       String finalInput = userInput;

//       if (finalInput.isEmpty ||
//           finalInput.endsWith('+') ||
//           finalInput.endsWith('-') ||
//           finalInput.endsWith('*') ||
//           finalInput.endsWith('/') ||
//           finalInput.endsWith('%')) {
//         result = '0';
//         return;
//       }

//       finalInput = finalInput.replaceAll('%', '/100');

//       Parser p = Parser();
//       Expression exp = p.parse(finalInput);
//       ContextModel cm = ContextModel();
//       double eval = exp.evaluate(EvaluationType.REAL, cm);
//       result = eval.toString();
//     } catch (e) {
//       result = 'Error';
//     }
//   }
// }
