import 'package:flutter_test/flutter_test.dart';
import 'package:zuno_devices/main.dart';
void main() {
  testWidgets('Zuno Devices shows device library', (tester) async {
    await tester.pumpWidget(const ZunoApp());
    expect(find.text('ZUNO DEVICES'), findsOneWidget);
    expect(find.text('Device collection'), findsOneWidget);
  });
}
