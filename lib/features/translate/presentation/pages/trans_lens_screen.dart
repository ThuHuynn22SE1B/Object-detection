import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../services/gemini_service.dart';

class TransLensScreen extends StatefulWidget {
  const TransLensScreen({super.key});

  @override
  State<TransLensScreen> createState() => _TransLensScreenState();
}

class _TransLensScreenState extends State<TransLensScreen>
    with SingleTickerProviderStateMixin {
  XFile? image;
  Uint8List? webImage;

  String detectedWord = "";
  String translatedWord = "";
  bool loading = false;

  /// ⚙️ ONLINE MODE (NEW)
  bool onlineMode = true;

  String toLang = "Vietnamese";

  final languages = [
    "Vietnamese",
    "French",
    "Spanish",
    "German",
    "Japanese",
    "Korean",
    "Chinese",
  ];

  late AnimationController _controller;
  late Animation<double> _fadeScale;

  final FlutterTts _tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _fadeScale = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _tts.stop();
    _controller.dispose();
    super.dispose();
  }

  String _getTtsLang(String lang) {
    switch (lang) {
      case "Vietnamese":
        return "vi-VN";
      case "French":
        return "fr-FR";
      case "Japanese":
        return "ja-JP";
      case "Korean":
        return "ko-KR";
      case "Chinese":
        return "zh-CN";
      case "German":
        return "de-DE";
      case "Spanish":
        return "es-ES";
      default:
        return "en-US";
    }
  }

  Future<void> _speakEnglish() async {
    if (detectedWord.isEmpty) return;
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.45);
    await _tts.speak(detectedWord);
  }

  Future<void> _speakTranslated() async {
    if (translatedWord.isEmpty) return;
    await _tts.setLanguage(_getTtsLang(toLang));
    await _tts.setSpeechRate(0.45);
    await _tts.speak(translatedWord);
  }

  Future<void> snapImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      webImage = kIsWeb ? await picked.readAsBytes() : null;
      setState(() {
        image = picked;
        detectedWord = "";
        translatedWord = "";
      });
    }
  }

  String _offlineTranslate(String word, String lang) {
    const dict = {
      "Vietnamese": "vật thể",
      "French": "objet",
      "Japanese": "物",
      "Korean": "물체",
      "Chinese": "物体",
      "Spanish": "objeto",
      "German": "Objekt",
    };
    return dict[lang] ?? word;
  }

  Future<void> processImage() async {
    if (image == null || loading) return;
    setState(() => loading = true);

    try {
      final bytes =
          kIsWeb ? webImage! : await File(image!.path).readAsBytes();

      if (!onlineMode) {
        detectedWord = "object";
        translatedWord = _offlineTranslate(detectedWord, toLang);
      } else {
        final result = await GeminiService.detectAndTranslate(
          base64Image: base64Encode(bytes),
          targetLang: toLang,
        );

        detectedWord = result["english"] ?? "";
        translatedWord = result["translated"] ?? "";
      }

      _controller.forward(from: 0);
    } catch (_) {
      detectedWord = detectedWord.isNotEmpty ? detectedWord : "object";
      translatedWord = _offlineTranslate(detectedWord, toLang);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("⚠️ Online quota exceeded → switched to offline mode"),
        ),
      );
    }

    setState(() => loading = false);
  }

  BoxDecoration _neumorphicBox({double radius = 20}) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.18),
          offset: const Offset(0, 8),
          blurRadius: 20,
        ),
        BoxShadow(
          color: Colors.white,
          offset: const Offset(-6, -6),
          blurRadius: 12,
        ),
      ],
    );
  }

  Widget _chip(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
            color: Colors.grey.shade100, borderRadius: BorderRadius.circular(20)),
        child: Text(text, style: const TextStyle(color: Colors.black87)),
      );

  Widget _btn(String text, IconData icon, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: FaIcon(icon, color: Colors.white, size: 18),
      label: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        backgroundColor: Colors.black87,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 6,
      ),
    );
  }

  Widget _ghostButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: FaIcon(icon, color: Colors.black54, size: 18),
      ),
    );
  }

  // ================== UI ==================
  @override
  Widget build(BuildContext context) {
    // Force white background look; keep text/icons dark for contrast
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            children: [
              // Top bar: title + settings
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      // small logo circle
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 6),
                            )
                          ],
                        ),
                        child: const Center(
                          child: FaIcon(FontAwesomeIcons.cameraRetro,
                              color: Colors.white, size: 20),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "TransLens",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _ghostButton(FontAwesomeIcons.circleInfo, () {
                        // optional info action
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          builder: (ctx) => Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text("TransLens",
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 8),
                                const Text(
                                  "Chụp ảnh, nhận diện và dịch nhanh. Bật/tắt Online Mode để dùng Gemini hoặc chế độ demo offline.",
                                  style: TextStyle(color: Colors.black54),
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  child: const Text("Đóng"),
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      const SizedBox(width: 10),
                      _ghostButton(FontAwesomeIcons.gear, () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          builder: (ctx) => Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SwitchListTile(
                                  title: const Text("Online Mode (Gemini)"),
                                  subtitle: const Text(
                                      "Turn off to use offline demo mode"),
                                  value: onlineMode,
                                  onChanged: (v) => setState(() => onlineMode = v),
                                ),
                                const SizedBox(height: 8),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  child: const Text("Đóng"),
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 18),

              // Language selector
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _chip("English"),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: FaIcon(FontAwesomeIcons.arrowRight, size: 16, color: Colors.black54),
                    ),
                    DropdownButton<String>(
                      value: toLang,
                      dropdownColor: Colors.white,
                      style: const TextStyle(color: Colors.black87),
                      underline: const SizedBox(),
                      items: languages
                          .map((e) => DropdownMenuItem(
                                value: e,
                                child: Text(e, style: const TextStyle(color: Colors.black87)),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() => toLang = v!),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Image preview card (neumorphic)
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: _neumorphicBox(radius: 20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: image == null
                        ? Container(
                            color: Colors.grey.shade50,
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  FaIcon(FontAwesomeIcons.camera, size: 56, color: Colors.black26),
                                  SizedBox(height: 8),
                                  Text("No image yet", style: TextStyle(color: Colors.black38)),
                                ],
                              ),
                            ),
                          )
                        : kIsWeb
                            ? Image.memory(webImage!, fit: BoxFit.cover)
                            : Image.file(File(image!.path), fit: BoxFit.cover),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // Result area
              if (loading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: CircularProgressIndicator(color: Colors.black87),
                )
              else if (translatedWord.isNotEmpty)
                ScaleTransition(
                  scale: _fadeScale,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(detectedWord,
                              style: const TextStyle(color: Colors.black54)),
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.volumeHigh, color: Colors.black54),
                            onPressed: _speakEnglish,
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(translatedWord,
                              style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87)),
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.volumeHigh, color: Colors.black54),
                            onPressed: _speakTranslated,
                          )
                        ],
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 14),

              // Action buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Snap button (gradient)
                  ElevatedButton.icon(
                    onPressed: snapImage,
                    icon: const FaIcon(FontAwesomeIcons.camera, color: Colors.white),
                    label: const Text("Snap", style: TextStyle(fontWeight: FontWeight.w600)),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      backgroundColor: Colors.black87,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 8,
                    ),
                  ),
                  const SizedBox(width: 12),
                  if (image != null)
                    ElevatedButton.icon(
                      onPressed: processImage,
                      icon: const FaIcon(FontAwesomeIcons.language, color: Colors.white),
                      label: const Text("Translate", style: TextStyle(fontWeight: FontWeight.w600)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        backgroundColor: Colors.black87,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        elevation: 8,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
