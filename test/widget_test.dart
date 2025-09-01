import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_task/main.dart'; 

void main() {
  testWidgets('Form login menampilkan field dan tombol', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MaterialApp(home: LoginScreen()));

    
    expect(find.text('Login'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });

  testWidgets('Validasi form: email kosong', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginScreen()));
    await tester.pump();

    
    await tester.tap(find.text('Login'));
    await tester.pump();

    
    expect(find.text('Email harus diisi'), findsOneWidget);
  });
}
