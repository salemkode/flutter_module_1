import 'package:flutter/material.dart';

void main() {
  runApp(const TasbihApp());
}

class TasbihApp extends StatelessWidget {
  const TasbihApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مسبحة رقمية',
      // يضمن ظهور النصوص العربية بشكل صحيح من اليمين إلى اليسار
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl, 
          child: child!,
        );
      },
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const TasbihScreen(),
    );
  }
}

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  // عدادات الأذكار، القيمة القصوى هي 33
  int alhamdulillahCount = 0;
  int subhanallahCount = 0;
  int allahuAkbarCount = 0;

  // الدالة التي تزيد العداد وتتأكد أنه لا يتجاوز 33
  void _incrementCount(String tasbihType) {
    setState(() {
      if (tasbihType == 'alhamdulillah' && alhamdulillahCount < 33) {
        alhamdulillahCount++;
      } else if (tasbihType == 'subhanallah' && subhanallahCount < 33) {
        subhanallahCount++;
      } else if (tasbihType == 'allahuAkbar' && allahuAkbarCount < 33) {
        allahuAkbarCount++;
      }
    });
  }

  // الدالة التي تقوم بتصفير جميع العدادات إلى 0
  void _resetCounts() {
    setState(() {
      alhamdulillahCount = 0;
      subhanallahCount = 0;
      allahuAkbarCount = 0;
    });
  }

  // بناء زر التسبيح
  Widget _buildTasbihButton(String text, int count, String tasbihType) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(200, 60),
          textStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          backgroundColor: Colors.teal[700],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        // يتم تعطيل الزر (يصبح غير قابل للضغط) إذا وصل العدد إلى 33
        onPressed: count < 33 ? () => _incrementCount(tasbihType) : null, 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text),
            const SizedBox(height: 5),
            Text('$count / 33', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مسبحة رقمية'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // الأزرار الثلاثة التي تتوقف عند 33
            _buildTasbihButton('الحمد لله', alhamdulillahCount, 'alhamdulillah'),
            _buildTasbihButton('سبحان الله', subhanallahCount, 'subhanallah'),
            _buildTasbihButton('الله أكبر', allahuAkbarCount, 'allahuAkbar'),
            
            const SizedBox(height: 30),
            
            // زر التصفير (إعادة تعيين)
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(180, 50),
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                textStyle: const TextStyle(fontSize: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: _resetCounts, // استدعاء دالة التصفير
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة تعيين'),
            ),
          ],
        ),
      ),
    );
  }
}