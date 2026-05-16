import 'package:calculator/widget/calc_icon.dart';
import 'package:calculator/widget/my_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CalcScreen extends StatefulWidget {
  const CalcScreen({super.key});

  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {
  TextEditingController num1Controller = TextEditingController();
  TextEditingController num2Controller = TextEditingController();
  double result = 0;

  void calc(String op) {
    double a = double.tryParse(num1Controller.text) ?? 0;
    double b = double.tryParse(num2Controller.text) ?? 0;

    setState(() {
      if (op == '+') result = a + b;
      if (op == '-') result = a - b;
      if (op == '*') result = a * b;
      if (op == '/') result = b != 0 ? a / b : 0;
      num1Controller.clear();
      num2Controller.clear();
    });
  }

  @override
  void initState() {
    num1Controller = TextEditingController();
    num2Controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Calculator',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22.sp,
            color: Colors.black,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(Icons.calculate, size: 40, color: Colors.deepOrange),
        ),
        leadingWidth: 40.w,
      ),
      body: Column(
        children: [
          MyTextField(controller: num1Controller, hintText: 'Enter num 1'),
          MyTextField(controller: num2Controller, hintText: 'Enter num 2'),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CalcIcons(
                icon: Icon(Icons.add),
                ontap: () {
                  calc('+');
                },
              ),
              CalcIcons(
                icon: Icon(Icons.remove),
                ontap: () {
                  calc('-');
                },
              ),
              CalcIcons(
                icon: Icon(Icons.close),
                ontap: () {
                  calc('*');
                },
              ),
              CalcIcons(
                icon: Icon(Icons.percent),
                ontap: () {
                  calc('/');
                },
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            width: double.infinity.w,
            height: 50.h,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              '$result',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22.sp,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
