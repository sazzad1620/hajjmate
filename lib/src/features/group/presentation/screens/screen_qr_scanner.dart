import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_code.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

// Scans the leader's QR and goes back with the join code inside it.
class ScreenQrScanner extends StatefulWidget {
  const ScreenQrScanner({super.key});

  @override
  State<ScreenQrScanner> createState() => _ScreenQrScannerState();
}

class _ScreenQrScannerState extends State<ScreenQrScanner> {
  bool _found = false;
  bool _isOtherQr = false;

  void _onDetect(BarcodeCapture capture) {
    // The camera reports the same code many times; only the first counts.
    if (_found) return;
    for (final barcode in capture.barcodes) {
      final code = JoinCode.fromQr(barcode.rawValue ?? '');
      if (code != null) {
        _found = true;
        context.pop(code);
        return;
      }
    }
    if (!_isOtherQr) setState(() => _isOtherQr = true);
  }

  Widget _note(String text) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.scanQr)),
      body: Stack(
        children: [
          MobileScanner(
            onDetect: _onDetect,
            errorBuilder: (context, error) =>
                Center(child: _note(context.l10n.cameraUnavailable)),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              child: _note(
                _isOtherQr ? context.l10n.notOurQr : context.l10n.pointAtQr,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
