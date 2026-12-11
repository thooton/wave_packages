import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/rust/api/model.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:refena_flutter/refena_flutter.dart';

const _android = MethodChannel('org.localsend.localsend_app/localsend');
const _folder = 'SD card/Download/LocalSend';

class WaveKeypad extends StatefulWidget {
  const WaveKeypad({super.key});

  @override
  State<WaveKeypad> createState() => _WaveKeypadState();
}

class _WaveKeypadState extends State<WaveKeypad> with Refena, WidgetsBindingObserver {
  List<CrossFile> _files = [];
  String? _card;
  String? _notice;
  String? _offerChecked;
  Device? _target;
  bool _choosing = false;
  bool _busy = false;
  bool _scanning = false;
  bool _starting = true;
  bool _discoveryStarted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_start()));
  }

  Future<void> _start() async {
    try {
      // Attach the listener before the server sends its first announcement.
      if (!_discoveryStarted) {
        _discoveryStarted = true;
        unawaited(
          ref.redux(nearbyDevicesProvider).dispatchAsync(StartDiscoveryListener()).then<void>((_) {}).catchError((Object _) {
            _discoveryStarted = false;
            _show('Discovery failed. Check Wi-Fi or enter an address.');
          }),
        );
      }
      await ref.notifier(serverProvider).startServerFromSettings();
    } catch (error) {
      _show('Cannot start LocalSend: $error');
    } finally {
      if (mounted) setState(() => _starting = false);
    }
    await _updateCard();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_updateCard());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _show(String? message) {
    if (mounted) setState(() => _notice = message);
  }

  Future<void> _updateCard({bool ask = false}) async {
    try {
      final status = await _android.invokeMethod<String>(ask ? 'xpCardSetup' : 'xpCardStatus');
      if (!mounted) return;
      setState(() {
        _card = status;
        if (ask) _notice = status == 'grant' ? 'SD card access was not granted.' : null;
      });
    } on PlatformException catch (error) {
      _show(error.message ?? 'Could not access the SD card.');
    }
  }

  Future<void> _pick() async {
    if (_busy) return;
    _busy = true;
    try {
      final files = await pickFilesAndroid();
      if (files == null || files.isEmpty || !mounted) return;
      final picked = await Future.wait(files.map(CrossFileConverters.convertFileInfo));
      if (!mounted) return;
      setState(() {
        _files = picked;
        _choosing = true;
        _target = null;
        _notice = null;
      });
      unawaited(_scan());
    } on PlatformException catch (error) {
      if (error.code != 'CANCELED') _show(error.message ?? 'Could not open the file picker.');
    } finally {
      _busy = false;
    }
  }

  Future<void> _scan() async {
    if (_scanning) return;
    setState(() => _scanning = true);
    try {
      await ref.global.dispatchAsync(StartSmartScan());
    } catch (_) {
      _show('Discovery failed. Check Wi-Fi or enter an address.');
    } finally {
      if (mounted) setState(() => _scanning = false);
    }
  }

  Future<void> _address() async {
    final target = await Navigator.of(context).push<Device>(MaterialPageRoute(builder: (_) => const _Address()));
    if (target != null && mounted) setState(() => _target = target);
  }

  Future<void> _send(Device target) async {
    if (_busy) return;
    _busy = true;
    try {
      await ref.notifier(sendProvider).startSession(target: target, files: _files, background: false);
    } catch (error) {
      _show('Could not send: $error');
    } finally {
      _busy = false;
    }
  }

  Future<void> _accept(ReceiveSessionState session) async {
    try {
      final server = ref.notifier(serverProvider);
      if (session.message case final message?) {
        await server.acceptFileRequest({});
        _show('Message: $message');
      } else {
        await server.acceptFileRequest({for (final f in session.files.values) f.file.id: f.file.fileName});
      }
    } on PlatformException catch (error) {
      if (!mounted) return;
      if (ref.read(serverProvider)?.session?.sessionId == session.sessionId) {
        ref.notifier(serverProvider).declineFileRequest();
      }
      _show(error.message ?? 'Cannot receive to the SD card.');
      unawaited(_updateCard());
    }
  }

  void _back() {
    final receive = ref.read(serverProvider)?.session;
    if (receive != null) {
      final service = ref.notifier(serverProvider);
      switch (receive.status) {
        case SessionStatus.waiting:
          service.declineFileRequest();
        case SessionStatus.sending:
          service.cancelSession();
        default:
          service.closeSession();
      }
      return;
    }
    final send = ref.read(sendProvider).values.firstOrNull;
    if (send != null) {
      if (_active(send.status)) {
        ref.notifier(sendProvider).cancelSession(send.sessionId);
      } else {
        ref.notifier(sendProvider).closeSession(send.sessionId);
        if (send.status == SessionStatus.finished) _home();
      }
      return;
    }
    setState(() {
      if (_target != null) {
        _target = null;
      } else {
        _choosing = false;
        _files = [];
      }
    });
  }

  void _home() => setState(() {
    _files = [];
    _target = null;
    _choosing = false;
    _notice = null;
  });

  @override
  Widget build(BuildContext context) {
    final server = ref.watch(serverProvider);
    final incoming = server?.session;
    // The card can come out while LocalSend stays open: check it again for each offer.
    if (incoming != null && incoming.status == SessionStatus.waiting && incoming.sessionId != _offerChecked) {
      _offerChecked = incoming.sessionId;
      WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_updateCard()));
    }
    final outgoing = ref.watch(sendProvider).values.firstOrNull;
    final devices = ref.watch(nearbyDevicesProvider).devices.values.toList()..sort((a, b) => a.alias.toLowerCase().compareTo(b.alias.toLowerCase()));
    final ip = ref.watch(localIpProvider).localIps.firstOrNull;
    final target = _target;

    final (page, title, controls) = switch ((incoming, outgoing, target, _choosing)) {
      (final receive?, _, _, _) => ('${receive.sessionId}/${receive.status}', 'Receive', _receiveControls(receive)),
      (_, final send?, _, _) => ('${send.sessionId}/${send.status}', 'Send', _sendControls(send)),
      (_, _, final peer?, _) => (
        'confirm',
        'Send files?',
        <Widget>[
          Text('To ${peer.alias} (${peer.ip})'),
          ..._names(_files.map((file) => file.name)),
          waveKeypadButton('Send now', () => _send(peer), first: true),
          waveKeypadButton('Back', _back),
        ],
      ),
      (_, _, _, true) => (
        'peers',
        'Choose device',
        <Widget>[
          Text('${_files.length} selected'),
          waveKeypadButton(_scanning ? 'Scanning…' : 'Scan again', _scan, first: true),
          for (final peer in devices)
            waveKeypadButton('${peer.alias}\n${peer.ip}', () => setState(() => _target = peer), key: ValueKey(peer.fingerprint)),
          waveKeypadButton('Enter IP address', _address),
          waveKeypadButton('Choose other files', _pick),
          waveKeypadButton('Back', _back),
        ],
      ),
      _ => (
        'home',
        'LocalSend',
        <Widget>[
          if (_starting)
            const Text('Starting…')
          else if (server == null)
            waveKeypadButton('Restart LocalSend', _start, first: true)
          else ...[
            Text('${server.alias}${ip == null ? '' : '\n$ip:${server.port}'}'),
            waveKeypadButton('Send files', _pick, first: true),
            const SizedBox(height: 6),
            const Text('Receive', style: TextStyle(fontWeight: FontWeight.bold)),
            if (_card == 'ready')
              const Text('Ready • $_folder')
            else if (_card == 'missing') ...[
              const Text('Insert a writable SD card to receive files.'),
              waveKeypadButton('Check SD card', _updateCard),
            ] else
              waveKeypadButton('Allow SD card access', () => _updateCard(ask: true)),
          ],
          waveKeypadButton('Licenses', () => showLicensePage(context: context, applicationName: 'LocalSend for Wave')),
        ],
      ),
    };
    return PopScope(
      canPop: page == 'home' || page == 'starting',
      onPopInvokedWithResult: (popped, _) {
        if (!popped) _back();
      },
      child: WaveKeypadPage(
        page: page,
        title: title,
        controls: [
          if (_notice case final message?) Text(message, style: const TextStyle(fontWeight: FontWeight.bold)),
          ...controls,
        ],
      ),
    );
  }

  List<Widget> _receiveControls(ReceiveSessionState session) => [
    Text('From ${session.senderAlias}'),
    if (session.status == SessionStatus.waiting) ...[
      if (session.message case final message?)
        Text(message)
      else ...[
        ..._names(session.files.values.map((file) => file.file.fileName)),
        if (_card != 'ready') const Text('A writable SD card and permission are required.') else const Text(_folder),
      ],
      waveKeypadButton('Decline', _back, first: true),
      if (session.message == null && _card != 'ready')
        waveKeypadButton('Check / allow SD card', () => _updateCard(ask: true))
      else
        waveKeypadButton(session.message == null ? 'Accept files' : 'OK', () => _accept(session)),
    ] else ...[
      Text(_status(session.status)),
      if (session.status == SessionStatus.sending) _progress(session.sessionId, session.files.keys),
      if (session.status == SessionStatus.finished) const Text('Saved to $_folder'),
      if (session.status == SessionStatus.finishedWithErrors) const Text('Some files could not be saved to the SD card.'),
      waveKeypadButton(_active(session.status) ? 'Cancel' : 'Done', _back, first: true),
    ],
  ];

  List<Widget> _sendControls(SendSessionState session) => [
    Text('To ${session.target.alias}'),
    Text(_status(session.status)),
    if (session.status == SessionStatus.sending) _progress(session.sessionId, session.files.keys),
    waveKeypadButton(_active(session.status) ? 'Cancel' : 'Done', _back, first: true),
  ];

  Widget _progress(String session, Iterable<String> files) {
    final transfers = ref.watch(fileTransferProvider);
    final sum = files.fold<double>(0, (total, id) => total + transfers.getProgress(sessionId: session, fileId: id));
    final value = files.isEmpty ? 0.0 : sum / files.length;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: LinearProgressIndicator(value: value),
    );
  }
}

class _Address extends StatefulWidget {
  const _Address();

  @override
  State<_Address> createState() => _AddressState();
}

class _AddressState extends State<_Address> with Refena {
  String _input = '';
  String? _error;
  bool _looking = false;

  Future<void> _submit() async {
    if (_looking) return;
    final fields = _input.split(':');
    final ip = InternetAddress.tryParse(fields.first);
    final port = fields.length == 2 ? int.tryParse(fields.last) : ref.read(serverProvider)?.port;
    if (fields.length > 2 || ip?.type != InternetAddressType.IPv4 || port == null || port < 1 || port > 65535) {
      setState(() => _error = 'Enter an IPv4 address, optionally with :port.');
      return;
    }
    setState(() {
      _looking = true;
      _error = null;
    });
    try {
      final response = await ref
          .read(httpProvider)
          .discovery
          .register(protocol: ProtocolType.https, ip: ip!.address, port: port, payload: ref.read(deviceFullInfoProvider).toRegisterDto())
          .timeout(const Duration(seconds: 6));
      if (mounted) Navigator.of(context).pop(response.body.toDevice(ip.address, port, true));
    } catch (_) {
      if (mounted) {
        setState(() {
          _looking = false;
          _error = 'No encrypted LocalSend peer at that address.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => WaveKeypadPage(
    page: 'address',
    title: 'Peer address',
    controls: [
      Text(_input.isEmpty ? 'IPv4 address or IP:port' : _input),
      if (_error case final error?) Text(error),
      WaveAddressKeys(
        onKey: (key) {
          if (_looking) return;
          setState(() {
            _error = null;
            if (key == '⌫') {
              if (_input.isNotEmpty) _input = _input.substring(0, _input.length - 1);
            } else if (_input.length < 21) {
              _input += key;
            }
          });
        },
      ),
      waveKeypadButton(_looking ? 'Looking…' : 'Find device', _submit),
      waveKeypadButton('Back', () => Navigator.of(context).pop()),
    ],
  );
}

/// The XP3800 does not need to enter punctuation through its Android IME.
class WaveAddressKeys extends StatelessWidget {
  const WaveAddressKeys({required this.onKey, super.key});

  final ValueChanged<String> onKey;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final row in const ['123.', '456:', '789⌫', '0'])
        Row(
          children: [
            for (final key in row.split(''))
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: waveKeypadButton(key, () => onKey(key), first: key == '1', centered: true),
                ),
              ),
            if (row == '0') const Spacer(flex: 3),
          ],
        ),
    ],
  );
}

bool _active(SessionStatus status) => status == SessionStatus.waiting || status == SessionStatus.sending;

String _status(SessionStatus status) => switch (status) {
  SessionStatus.waiting => 'Waiting for the receiver…',
  SessionStatus.sending => 'Transferring…',
  SessionStatus.finished => 'Transfer complete',
  SessionStatus.finishedWithErrors => 'Transfer failed or incomplete',
  SessionStatus.declined => 'Declined by receiver',
  SessionStatus.recipientBusy => 'Receiver is busy',
  SessionStatus.tooManyAttempts => 'Too many PIN attempts',
  SessionStatus.canceledBySender => 'Canceled by sender',
  SessionStatus.canceledByReceiver => 'Canceled by receiver',
};

List<Widget> _names(Iterable<String> names) => [
  for (final name in names.take(4)) Text(name, maxLines: 2, overflow: TextOverflow.ellipsis),
  if (names.length > 4) Text('… and ${names.length - 4} more'),
];

Widget waveKeypadButton(String label, VoidCallback action, {bool first = false, bool centered = false, Key? key}) => Padding(
  key: key,
  padding: const EdgeInsets.symmetric(vertical: 2),
  child: OutlinedButton(
    autofocus: first,
    onPressed: action,
    style: ButtonStyle(
      alignment: centered ? Alignment.center : Alignment.centerLeft,
      minimumSize: const WidgetStatePropertyAll(Size(0, 38)),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 10, vertical: 5)),
      backgroundColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.focused) ? const Color(0xff00675f) : null),
      foregroundColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.focused) ? Colors.white : null),
      side: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.focused) ? const BorderSide(color: Colors.white, width: 2) : const BorderSide(color: Colors.grey),
      ),
    ),
    child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis),
  ),
);

/// Shared scroll and focus behavior of every step in the keypad flow.
class WaveKeypadPage extends StatelessWidget {
  const WaveKeypadPage({required this.page, required this.title, required this.controls, super.key});

  final String page;
  final String title;
  final List<Widget> controls;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title), toolbarHeight: 36, automaticallyImplyLeading: false),
    body: FocusTraversalGroup(
      key: ValueKey(page),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(10, 4, 10, 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: controls),
      ),
    ),
  );
}
