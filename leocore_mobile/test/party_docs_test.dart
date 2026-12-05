import 'package:flutter_test/flutter_test.dart';
import 'package:leocore_mobile/models/documents.dart';

void main() {
  test('party documents response parses as a found lookup with its files', () {
    final l = DocLookup.fromJson({
      'found': true, 'docType': 'Customer', 'docId': 12, 'docNumber': 'SALMAN RADI AL-HALAL & SONS WLL',
      'docTypeLabel': 'Customer documents', 'partyLabel': 'Customer', 'party': 'SALMAN RADI AL-HALAL & SONS WLL',
      'canAttach': true, 'canDelete': false, 'attachmentCount': 1,
      'attachments': [ {'id': 5, 'fileName': 'CR-copy.pdf', 'fileSize': 1200} ],
    });
    expect(l.found, isTrue);
    expect(l.docType, 'Customer');
    expect(l.canAttach, isTrue);
    expect(l.attachments!.length, 1);
  });
}
