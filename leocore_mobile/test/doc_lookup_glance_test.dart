import 'package:flutter_test/flutter_test.dart';
import 'package:leocore_mobile/models/documents.dart';

void main() {
  test('lookup carries party, date and amount (1.6.68+)', () {
    final l = DocLookup.fromJson({
      'found': true, 'docType': 'JournalEntry', 'docId': 5, 'docNumber': 'PAY-2026-0474',
      'docTypeLabel': 'Payment Voucher', 'partyLabel': 'Supplier', 'party': 'ACME W.L.L',
      'docDate': '2026-11-12', 'amount': 125.5, 'currency': 'BHD',
    });
    expect(l.party, 'ACME W.L.L');
    expect(l.partyLabel, 'Supplier');
    expect(l.amount, 125.5);
    expect(l.currency, 'BHD');
    expect(l.docDate, '2026-11-12');
  });

  test('older servers: no party / amount, nothing breaks', () {
    final l = DocLookup.fromJson({'found': true, 'docType': 'SalesInvoice', 'docId': 1, 'docNumber': 'INV-1', 'docTypeLabel': 'Sales Invoice'});
    expect(l.party, '');
    expect(l.amount, isNull);
    expect(l.docDate, '');
  });
}
