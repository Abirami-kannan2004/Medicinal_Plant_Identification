// screens/plant_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';
import '../models/plant_model.dart';
import '../services/tts_service.dart';
import '../utils/app_theme.dart';
import '../widgets/plant_chip.dart';

class PlantDetailScreen extends StatefulWidget {
  final PlantResult plant;
  final String language;

  const PlantDetailScreen({
    super.key,
    required this.plant,
    required this.language,
  });

  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen> {
  late String _language;
  bool _isSpeaking = false;
  final TtsService _tts = TtsService();

  @override
  void initState() {
    super.initState();
    _language = widget.language;
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  String get _displayName {
    switch (_language) {
      case 'தமிழ்':
        return widget.plant.nameTamil.isNotEmpty
            ? widget.plant.nameTamil
            : widget.plant.name;
      case 'हिंदी':
        return widget.plant.nameHindi.isNotEmpty
            ? widget.plant.nameHindi
            : widget.plant.name;
      default:
        return widget.plant.name;
    }
  }

  Future<void> _speak() async {
    setState(() => _isSpeaking = true);
    await _tts.speakPlantResult(
      plantName: _displayName,
      uses: widget.plant.medicinalUses.join(', '),
      language: _language,
    );
    if (mounted) setState(() => _isSpeaking = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverAppBar(
            pinned: true,
            expandedHeight: 180,
            backgroundColor: AppColors.greenDark,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _isSpeaking ? Icons.volume_up_rounded : Icons.volume_off_rounded,
                  color: _isSpeaking ? AppColors.greenLight : Colors.white70,
                ),
                onPressed: _isSpeaking ? _tts.stop : _speak,
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.greenDark, AppColors.greenMid],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      const Icon(
                        Icons.local_florist_rounded,
                        color: AppColors.greenLight,
                        size: 52,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _displayName,
                        style: GoogleFonts.playfairDisplay(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        widget.plant.scientificName,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Language selector
                  FadeInUp(
                    duration: const Duration(milliseconds: 400),
                    child: LanguageSelector(
                      selected: _language,
                      onChanged: (l) {
                        setState(() => _language = l);
                        _speak();
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Name in all languages card
                  FadeInUp(
                    delay: const Duration(milliseconds: 100),
                    duration: const Duration(milliseconds: 400),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _LangRow(lang: 'English', name: widget.plant.name),
                          const Divider(height: 16),
                          _LangRow(lang: 'தமிழ்', name: widget.plant.nameTamil),
                          const Divider(height: 16),
                          _LangRow(lang: 'हिंदी', name: widget.plant.nameHindi),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Description
                  FadeInUp(
                    delay: const Duration(milliseconds: 150),
                    duration: const Duration(milliseconds: 400),
                    child: _DetailSection(
                      title: 'ABOUT THIS PLANT',
                      child: Text(
                        widget.plant.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textMuted,
                          height: 1.7,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Medicinal uses
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 400),
                    child: _DetailSection(
                      title: 'MEDICINAL USES',
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: widget.plant.medicinalUses
                            .map((u) => UseChip(label: u))
                            .toList(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Diseases treated
                  FadeInUp(
                    delay: const Duration(milliseconds: 250),
                    duration: const Duration(milliseconds: 400),
                    child: _DetailSection(
                      title: 'DISEASES TREATED',
                      child: Column(
                        children: widget.plant.diseases
                            .map((d) => _DiseaseRow(disease: d))
                            .toList(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Confidence
                  FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    duration: const Duration(milliseconds: 400),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.greenPale.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.verified_rounded,
                            color: AppColors.greenMid,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Model confidence',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: LinearProgressIndicator(
                                    value: widget.plant.confidence,
                                    minHeight: 8,
                                    backgroundColor:
                                        AppColors.greenLight.withOpacity(0.2),
                                    valueColor:
                                        const AlwaysStoppedAnimation<Color>(
                                            AppColors.greenLight),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            '${(widget.plant.confidence * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.greenMid,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LangRow extends StatelessWidget {
  final String lang;
  final String name;
  const _LangRow({required this.lang, required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 64,
          child: Text(
            lang,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          name.isNotEmpty ? name : '—',
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final Widget child;
  const _DetailSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textMuted,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}

class _DiseaseRow extends StatelessWidget {
  final String disease;
  const _DiseaseRow({required this.disease});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.amber,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            disease,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
