// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:html' as html;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:apex_one/features/splash/presentation/widgets/money_stack_animation.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

const double previewSize = 256;
const double exportPixelRatio = 4;
const double symbolWidth = 153.6;
const double symbolHeight = 118.15;
const Color iconBackgroundColor = Color(0xFFFAFAFC);

void main() {
  runApp(const IconExportApp());
}

class IconExportApp extends StatelessWidget {
  const IconExportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IconExportScreen(),
    );
  }
}

class IconExportScreen extends StatefulWidget {
  const IconExportScreen({super.key});

  @override
  State<IconExportScreen> createState() => _IconExportScreenState();
}

class _IconExportScreenState extends State<IconExportScreen> {
  final GlobalKey _standardIconKey = GlobalKey();
  final GlobalKey _foregroundIconKey = GlobalKey();

  bool _exporting = false;
  String _status = 'Clique no botão para gerar os dois ícones.';

  Future<void> _exportIcons() async {
    if (_exporting) {
      return;
    }

    setState(() {
      _exporting = true;
      _status = 'Gerando os ícones...';
    });

    try {
      await WidgetsBinding.instance.endOfFrame;

      final standardBytes = await _captureIcon(_standardIconKey);
      final foregroundBytes = await _captureIcon(_foregroundIconKey);

      _downloadPng(bytes: standardBytes, fileName: 'magpie_icon.png');

      await Future<void>.delayed(const Duration(milliseconds: 300));

      _downloadPng(
        bytes: foregroundBytes,
        fileName: 'magpie_icon_foreground.png',
      );

      if (!mounted) {
        return;
      }

      setState(() {
        _status =
            'Ícones gerados com sucesso!\n\n'
            'Os arquivos foram enviados para a pasta Downloads:\n'
            'magpie_icon.png\n'
            'magpie_icon_foreground.png';
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _status = 'Não foi possível gerar os ícones.\n\nErro: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _exporting = false;
        });
      }
    }
  }

  Future<Uint8List> _captureIcon(GlobalKey boundaryKey) async {
    final renderObject = boundaryKey.currentContext?.findRenderObject();

    if (renderObject is! RenderRepaintBoundary) {
      throw StateError('A área do ícone ainda não foi renderizada.');
    }

    final image = await renderObject.toImage(pixelRatio: exportPixelRatio);

    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

    image.dispose();

    if (byteData == null) {
      throw StateError('O navegador não conseguiu criar o arquivo PNG.');
    }

    return byteData.buffer.asUint8List();
  }

  void _downloadPng({required Uint8List bytes, required String fileName}) {
    final blob = html.Blob([bytes], 'image/png');

    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..download = fileName
      ..style.display = 'none';

    html.document.body?.children.add(anchor);
    anchor.click();
    anchor.remove();

    html.Url.revokeObjectUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F2F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                children: [
                  const Text(
                    'Exportar ícones do Apex One',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Os dois arquivos serão gerados em 1024 × 1024.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF626670), fontSize: 15),
                  ),
                  const SizedBox(height: 32),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 24,
                    runSpacing: 24,
                    children: [
                      _IconPreview(
                        title: 'Ícone com fundo',
                        previewBackground: Colors.white,
                        child: RepaintBoundary(
                          key: _standardIconKey,
                          child: const SizedBox(
                            width: previewSize,
                            height: previewSize,
                            child: ColoredBox(
                              color: iconBackgroundColor,
                              child: Center(
                                child: SizedBox(
                                  width: symbolWidth,
                                  height: symbolHeight,
                                  child: CustomPaint(
                                    painter: MoneyStackSymbolPainter(),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      _IconPreview(
                        title: 'Ícone transparente',
                        previewBackground: const Color(0xFFDADDE3),
                        child: RepaintBoundary(
                          key: _foregroundIconKey,
                          child: const SizedBox(
                            width: previewSize,
                            height: previewSize,
                            child: Center(
                              child: SizedBox(
                                width: symbolWidth,
                                height: symbolHeight,
                                child: CustomPaint(
                                  painter: MoneyStackSymbolPainter(),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: 300,
                    height: 54,
                    child: FilledButton(
                      onPressed: _exporting ? null : _exportIcons,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF111111),
                        foregroundColor: Colors.white,
                      ),
                      child: Text(
                        _exporting ? 'Gerando...' : 'Gerar e baixar os ícones',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    _status,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF626670),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _IconPreview extends StatelessWidget {
  const _IconPreview({
    required this.title,
    required this.previewBackground,
    required this.child,
  });

  final String title;
  final Color previewBackground;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: previewBackground,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Color(0x18000000),
                blurRadius: 24,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: child,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF111111),
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
