// screens/camera_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';
import '../utils/app_theme.dart';
import '../services/api_service.dart';
import 'result_screen.dart';

class CameraScreen extends StatefulWidget {
  final bool openGallery;
  const CameraScreen({super.key, this.openGallery = false});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;
  bool _isLoading = false;
  bool _multiPlantMode = true;
  String _selectedLanguage = 'English';
  bool _voiceEnabled = true;

  @override
  void initState() {
    super.initState();
    if (widget.openGallery) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _pickFromGallery());
    }
  }

  Future<void> _pickFromCamera() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      maxWidth: 1024,
      maxHeight: 1024,
    );
    if (photo != null) {
      setState(() => _selectedImage = File(photo.path));
    }
  }

  Future<void> _pickFromGallery() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1024,
      maxHeight: 1024,
    );
    if (photo != null) {
      setState(() => _selectedImage = File(photo.path));
    }
  }

  Future<void> _identify() async {
    if (_selectedImage == null) return;

    setState(() => _isLoading = true);

    try {
      final apiService = ApiService();

      // ── REAL API — connected to Flask + trained model ──
      final result = _multiPlantMode
          ? await apiService.predictMultiPlant(_selectedImage!)
          : await apiService.predictPlant(_selectedImage!);

      if (!mounted) return;

      if (result.success) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(
              imageFile: _selectedImage!,
              detectionResult: result,
              initialLanguage: _selectedLanguage,
              voiceEnabled: _voiceEnabled,
            ),
          ),
        );
      } else {
        _showError(result.message);
      }
    } catch (e) {
      _showError('Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.red.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        backgroundColor: AppColors.bgDark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Identify Plant',
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() => _selectedImage = null);
            },
            child: const Text(
              'Reset',
              style: TextStyle(color: AppColors.greenLight),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _selectedImage == null
                  ? _buildViewfinder()
                  : _buildPreview(),
            ),
            _buildControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildViewfinder() {
    return GestureDetector(
      onTap: _pickFromCamera,
      child: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF0A1F12),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.greenLight.withOpacity(0.2),
          ),
        ),
        child: Stack(
          children: [
            ..._buildCorners(),
            Positioned(
              top: 16,
              left: 0,
              right: 0,
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                  decoration: BoxDecoration(
                    color: _multiPlantMode
                        ? AppColors.greenLight.withOpacity(0.15)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _multiPlantMode
                          ? AppColors.greenLight
                          : Colors.transparent,
                    ),
                  ),
                  child: Text(
                    _multiPlantMode
                        ? '✦ Multi-plant mode ON'
                        : 'Single plant mode',
                    style: const TextStyle(
                      color: AppColors.greenLight,
                      fontSize: 10,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white.withOpacity(0.15),
                    size: 64,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'TAP TO TAKE PHOTO',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.3),
                      fontSize: 11,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreview() {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.greenMid.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.file(
              _selectedImage!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
        Positioned(
          top: 28,
          right: 28,
          child: GestureDetector(
            onTap: _pickFromCamera,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.refresh, color: Colors.white, size: 14),
                  SizedBox(width: 4),
                  Text(
                    'Retake',
                    style: TextStyle(color: Colors.white, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildControls() {
    return FadeInUp(
      duration: const Duration(milliseconds: 500),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        decoration: BoxDecoration(
          color: const Color(0xFF0A150E),
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.06)),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _SettingTile(
                    label: 'Multi-plant',
                    value: _multiPlantMode ? 'On' : 'Off',
                    onTap: () =>
                        setState(() => _multiPlantMode = !_multiPlantMode),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: _showLanguagePicker,
                    child: _SettingTile(
                      label: 'Language',
                      value: _selectedLanguage,
                      onTap: _showLanguagePicker,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SettingTile(
                    label: 'Voice',
                    value: _voiceEnabled ? 'On' : 'Off',
                    onTap: () =>
                        setState(() => _voiceEnabled = !_voiceEnabled),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                GestureDetector(
                  onTap: _pickFromGallery,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.1)),
                    ),
                    child: const Icon(
                      Icons.photo_library_rounded,
                      color: Colors.white70,
                      size: 22,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _isLoading
                        ? Container(
                            height: 52,
                            decoration: BoxDecoration(
                              color: AppColors.greenMid,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Center(
                              child: SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5,
                                ),
                              ),
                            ),
                          )
                        : ElevatedButton.icon(
                            onPressed:
                                _selectedImage != null ? _identify : null,
                            icon: const Icon(Icons.search_rounded),
                            label: const Text('Identify'),
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 52),
                              backgroundColor: _selectedImage != null
                                  ? AppColors.greenLight
                                  : Colors.grey.shade700,
                              foregroundColor: AppColors.greenDark,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: _pickFromCamera,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.1)),
                    ),
                    child: const Icon(
                      Icons.camera_alt_rounded,
                      color: Colors.white70,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F1F16),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Language',
              style: GoogleFonts.playfairDisplay(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 16),
            ...AppConstants.languages.map((lang) => ListTile(
                  onTap: () {
                    setState(() => _selectedLanguage = lang);
                    Navigator.pop(context);
                  },
                  title: Text(lang,
                      style: const TextStyle(color: Colors.white)),
                  trailing: _selectedLanguage == lang
                      ? const Icon(Icons.check_circle,
                          color: AppColors.greenLight)
                      : null,
                )),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildCorners() {
    const c = AppColors.greenLight;
    const size = 28.0;
    const thick = 2.0;
    return [
      const Positioned(
        top: 24, left: 24,
        child: _Corner(size: size, thick: thick, color: c, top: true, left: true),
      ),
      const Positioned(
        top: 24, right: 24,
        child: _Corner(size: size, thick: thick, color: c, top: true, left: false),
      ),
      const Positioned(
        bottom: 24, left: 24,
        child: _Corner(size: size, thick: thick, color: c, top: false, left: true),
      ),
      const Positioned(
        bottom: 24, right: 24,
        child: _Corner(size: size, thick: thick, color: c, top: false, left: false),
      ),
    ];
  }
}

class _Corner extends StatelessWidget {
  final double size, thick;
  final Color color;
  final bool top, left;
  const _Corner({
    required this.size,
    required this.thick,
    required this.color,
    required this.top,
    required this.left,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _CornerPainter(
            color: color, thick: thick, top: top, left: left),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final Color color;
  final double thick;
  final bool top, left;
  _CornerPainter(
      {required this.color,
      required this.thick,
      required this.top,
      required this.left});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thick
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final x = left ? 0.0 : size.width;
    final y = top ? 0.0 : size.height;
    final dx = left ? size.width : -size.width;
    final dy = top ? size.height : -size.height;

    canvas.drawLine(Offset(x, y), Offset(x + dx, y), paint);
    canvas.drawLine(Offset(x, y), Offset(x, y + dy), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SettingTile extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  const _SettingTile(
      {required this.label, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.04),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 9,
                color: AppColors.greenLight,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}