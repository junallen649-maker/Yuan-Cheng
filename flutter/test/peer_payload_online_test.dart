import 'package:flutter_hbb/common/hbbs/hbbs.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('PeerPayload.toPeer maps backend status 1 to online true', () {
    final onlinePayload = PeerPayload.fromJson({
      'id': '1149968293',
      'status': 1,
      'info': {'device_name': 'allenroach-desktop', 'os': 'Windows'},
    });
    final offlinePayload = PeerPayload.fromJson({
      'id': '1827250380',
      'status': 0,
      'info': {'device_name': 'allenroach-desktop', 'os': 'Windows'},
    });

    expect(PeerPayload.toPeer(onlinePayload).online, isTrue);
    expect(PeerPayload.toPeer(offlinePayload).online, isFalse);
  });
}
