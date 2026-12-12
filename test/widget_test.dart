import 'package:flutter_test/flutter_test.dart';

import 'package:agro_nusantara/main.dart';

void main() {
  testWidgets('aplikasi terbuka dan menampilkan navigasi bawah',
      (tester) async {
    await tester.pumpWidget(const AgroApp());
    await tester.pump();
    expect(find.text('AGRO NUSANTARA'), findsWidgets);
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('AI Agro'), findsWidgets);
  });
}
