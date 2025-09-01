import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_task/main.dart'; 

void main() {
  test('Email valid mengembalikan true', () {
    expect(validateEmail('test@example.com'), true);
    expect(validateEmail('user@domain.co.id'), true);
  });

  test('Email tidak valid mengembalikan false', () {
    expect(validateEmail('salah'), false);
    expect(validateEmail(''), false);
    expect(validateEmail('user@domain'), false);
  });
}
