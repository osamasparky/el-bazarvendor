import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zeina_seller/main.export.dart';

void main() {
  const currency = {'uid': 'egp', 'name': 'EGP', 'symbol': 'ج.م', 'rate': 1};

  Map<String, dynamic> method(bool manual, Object? options) => {
        'id': 1,
        'percent_charge': 0,
        'currency': currency,
        'rate': 1,
        'name': 'x',
        'unique_code': 'X1',
        'payment_parameter': options,
        'is_manual': manual,
        'image': '',
        'callback_url': '',
      };

  // The app saves its settings on the phone and reads them back. An online
  // payment method without options used to break that and blank the pages.
  test('payment methods survive being saved', () {
    for (final (manual, options) in [
      (false, <String, dynamic>{'key': 'a'}),
      (false, <dynamic>[]),
      (false, null),
      (true, <dynamic>[<String, dynamic>{'name': 'n', 'type': 'text', 'is_required': '1'}]),
    ]) {
      final first = PaymentMethod.fromMap(method(manual, options));
      final again = PaymentMethod.fromMap(
        jsonDecode(jsonEncode(first.toMap())) as Map<String, dynamic>,
      );
      expect(again.parameters, first.parameters);
      expect(again.customParameters.length, first.customParameters.length);
    }
  });

  test('a product link is made from its name', () {
    expect('فستان صيفي / أحمر 50%'.toSlug, 'فستان-صيفي-أحمر-50');
    expect('  Nike  Air Max '.toSlug, 'nike-air-max');
    expect('***'.toSlug, 'product');
  });
}
