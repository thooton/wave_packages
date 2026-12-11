import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/pages/wave_keypad.dart';

void main() {
  testWidgets('D-pad traverses and scrolls on a 240x320 screen', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(240, 320);
    addTearDown(tester.view.reset);
    int? activated;
    await tester.pumpWidget(
      MaterialApp(
        home: WaveKeypadPage(
          page: 'peers',
          title: 'Choose device',
          controls: [for (var i = 0; i < 15; i++) waveKeypadButton('Peer $i', () => activated = i, first: i == 0)],
        ),
      ),
    );
    await tester.pumpAndSettle();

    for (var i = 0; i < 13; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(find.text('Peer 13').hitTestable(), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(activated, 13);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(activated, 12);
  });

  testWidgets('a new receive page focuses Decline, never Accept, by default', (tester) async {
    var action = '';
    var incoming = false;
    late VoidCallback open;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            open = () => setState(() => incoming = true);
            return WaveKeypadPage(
              page: incoming ? 'offer' : 'home',
              title: 'LocalSend',
              controls: [
                if (!incoming) waveKeypadButton('Send files', () => action = 'send', first: true),
                if (incoming) ...[
                  waveKeypadButton('Decline', () => action = 'decline', first: true),
                  waveKeypadButton('Accept files', () => action = 'accept'),
                ],
              ],
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(action, 'send');
    open();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(action, 'decline');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(action, 'accept');
  });

  testWidgets('the peer address keypad enters digits and punctuation with the D-pad alone', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(240, 320);
    addTearDown(tester.view.reset);
    final input = StringBuffer();
    await tester.pumpWidget(
      MaterialApp(
        home: WaveKeypadPage(
          page: 'address',
          title: 'Peer address',
          controls: [WaveAddressKeys(onKey: input.write)],
        ),
      ),
    );
    await tester.pumpAndSettle();
    for (final key in [
      LogicalKeyboardKey.select,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.select,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.select,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.select,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }
    expect(input.toString(), '1.:⌫');
  });
}
