import 'package:flutter/material.dart';

class TasbeehScreen extends StatefulWidget {
  @override
  _TasbeehScreenState createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int _counter = 0; // العداد الأساسي

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('السبحة الإلكترونية'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: GestureDetector(
        // تجعل الشاشة بأكملها قابلة للضغط لتسهيل التسبيح دون النظر للهاتف
        onTap: _incrementCounter,
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'اضغط في أي مكان للتسبيح',
                style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
              ),
              SizedBox(height: 40),
              
              // تصميم دائرة العداد
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.teal, width: 4),
                ),
                child: Center(
                  child: Text(
                    '$_counter',
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.teal.shade900),
                  ),
                ),
              ),
              SizedBox(height: 40),

              // زر إعادة الضبط (Reset)
              IconButton(
                icon: Icon(Icons.refresh, size: 36, color: Colors.red.shade400),
                onPressed: _resetCounter,
                tooltip: 'إعادة العداد للصفر',
              ),
              Text(
                'إعادة تعيين',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              )
            ],
          ),
        ),
      ),
    );
  }
}