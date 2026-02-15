import 'package:flutter/material.dart';
import 'package:flutter_application_3/lesson_3/calculatorScreen.dart';

class CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  double result = 0;

  double get firstValue => double.tryParse(firstController.text) ?? 0;
  double get secondValue => double.tryParse(secondController.text) ?? 0;

  void resetCalculator() {
    setState(() {
      firstController.clear();
      secondController.clear();
      result = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'калькулятор',
          
        ),
        backgroundColor: const Color.fromARGB(255, 250, 192, 255),
        foregroundColor: const Color.fromARGB(255, 12, 73, 123),
        elevation: 0,),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromARGB(255, 250, 192, 255),
              const Color.fromARGB(255, 224, 117, 243),
              Colors.lightBlueAccent
            ],
          ),
        ),
        
        child : Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          
          
          children: [
            TextField(
              controller: firstController,
              keyboardType: TextInputType.number,
              
              decoration: InputDecoration(
                labelText: 'Введите первое число',
                labelStyle: TextStyle(color: const Color.fromARGB(255, 199, 47, 212)),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color:Color.fromARGB(0, 119, 161, 164)),
                borderRadius: BorderRadius.circular(25),
                
                ),
              ),
            ),

            SizedBox(height: 16),

            TextField(
              controller: secondController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Введите второе число',
                labelStyle: TextStyle(color: const Color.fromARGB(255, 115, 26, 232)),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(25),
               ),
              ),
            ),

            SizedBox(height: 25),
            

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 213, 241, 90),
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue + secondValue;
                    });
                  },
                  child: Text('+', style: TextStyle(fontSize: 21)),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 121, 231, 178),
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue - secondValue;
                    });
                  },
                  child: Text('-', style: TextStyle(fontSize: 24)),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 180, 193, 250),
                  ),
                  onPressed: resetCalculator,
                  child: Text('Сброс', style: TextStyle(fontSize: 16)),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 248, 109, 227),
                  ),
                  onPressed: () {
                  
                    setState(() {
                      result = firstValue * secondValue;
                    });
                  },
                  child: Text('*', style: TextStyle(fontSize: 20)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 235, 75, 88),
                  ),
                  onPressed: () {
                    setState(() {
                      if (secondValue == 0) {
                        result = 0;
                      } else {
                        result = firstValue / secondValue;
                      }
                    });
                  },
                  child: Text('÷', style: TextStyle(fontSize: 20)),
                ),
              ],
            ),

            SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 161, 207, 232),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                'Результат: $result',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22),
              ),
            ),
          ],
        ),
      ))
    );
  }
}