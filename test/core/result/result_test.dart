import 'package:flutter_test/flutter_test.dart';
import 'package:exemplo/core/result/result.dart';

void main() {
  group('Result', () {
    test('cria resultado de sucesso', () {
      const result = Result.success('dados');

      expect(result.isSuccess, true);
      expect(result.isFailure, false);
      expect(result.dataOrNull, 'dados');
      expect(result.errorMessage, null);
    });

    test('cria resultado de erro', () {
      const result = Result.failure('erro ocorreu');

      expect(result.isSuccess, false);
      expect(result.isFailure, true);
      expect(result.dataOrNull, null);
      expect(result.errorMessage, 'erro ocorreu');
    });

    test('mapeia resultado de sucesso', () {
      const result = Result.success(42);
      final mapped = result.map((value) => value * 2);

      expect(mapped.isSuccess, true);
      expect(mapped.dataOrNull, 84);
    });

    test('mapeia resultado de erro', () {
      const result = Result.failure('erro');
      final mapped = result.map((value) => value * 2);

      expect(mapped.isFailure, true);
      expect(mapped.errorMessage, 'erro');
    });

    test('executa onSuccess apenas em sucesso', () {
      const result = Result.success('dados');
      String? captured;
      
      result.onSuccess((data) {
        captured = data;
      });

      expect(captured, 'dados');
    });

    test('executa onFailure apenas em erro', () {
      const result = Result.failure('erro');
      String? capturedMessage;
      Object? capturedError;
      
      result.onFailure((message, error) {
        capturedMessage = message;
        capturedError = error;
      });

      expect(capturedMessage, 'erro');
      expect(capturedError, null);
    });
  });
}
