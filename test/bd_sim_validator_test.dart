import 'package:flutter_test/flutter_test.dart';
import 'package:bd_sim_validator/bd_sim_validator.dart';


void main() {

  group('Validator',() {
    test('valid Gp Number', () {
      expect(BDPhoneValidator.isValid('01711111111'), true);
    });
    test('invalid Number',(){
      expect(BDPhoneValidator.isValid('12345'), false);
    });
  });

  group('Operator Detection', (){
    test('detects Grameenphone', (){
      expect(OperatorDetector.detect('01711111111'), BDOperator.grameenphone);
    });
    test('detects Banglalink', (){
      expect(OperatorDetector.detect('01911111111'), BDOperator.banglalink);
    });
  });

  group('Formatter', (){
    test('to international',(){
      expect(BDPhoneFormatter.toInternational('01711111111'), '+8801711111111');
    });
    test('to local', (){
      expect(BDPhoneFormatter.toLocal('+8801711111111'), '01711111111');
    });
  });
}
