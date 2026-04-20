// screens/result_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';
import '../models/plant_model.dart';
import '../services/tts_service.dart';
import '../utils/app_theme.dart';
import '../widgets/plant_chip.dart';
import 'plant_detail_screen.dart';

class ResultScreen extends StatefulWidget {
  final File imageFile;
  final DetectionResponse detectionResult;
  final String initialLanguage;
  final bool voiceEnabled;

  const ResultScreen({
    super.key,
    required this.imageFile,
    required this.detectionResult,
    required this.initialLanguage,
    required this.voiceEnabled,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late String _selectedLanguage;
  late int _selectedPlantIndex;
  bool _isSpeaking = false;
  final TtsService _tts = TtsService();

  // Colors for each detected plant dot
  final List<Color> _dotColors = [
    AppColors.greenLight,
    AppColors.amber,
    const Color(0xFF3A86FF),
    Colors.purpleAccent,
    Colors.pinkAccent,
  ];

  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.initialLanguage;
    _selectedPlantIndex = 0;
    if (widget.voiceEnabled && widget.detectionResult.plants.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _speakResult());
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  PlantResult get _selectedPlant =>
      widget.detectionResult.plants[_selectedPlantIndex];

  String _getPlantName(PlantResult plant) {
    switch (_selectedLanguage) {
      case 'தமிழ்':
        return plant.nameTamil.isNotEmpty ? plant.nameTamil : plant.name;
      case 'हिंदी':
        return plant.nameHindi.isNotEmpty ? plant.nameHindi : plant.name;
      default:
        return plant.name;
    }
  }

  Future<void> _speakResult() async {
    setState(() => _isSpeaking = true);
    final plant = _selectedPlant;
    await _tts.speakPlantResult(
      plantName: _getPlantName(plant),
      uses: plant.medicinalUses.join(', '),
      language: _selectedLanguage,
    );
    if (mounted) setState(() => _isSpeaking = false);
  }

  @override
  Widget build(BuildContext context) {
    final plants = widget.detectionResult.plants;
    final plant = _selectedPlant;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: CustomScrollView(
        slivers: [
          // ── Image app bar ──
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: AppColors.greenDark,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              // Voice button
              IconButton(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    _isSpeaking
                        ? Icons.volume_up_rounded
                        : Icons.volume_off_rounded,
                    key: ValueKey(_isSpeaking),
                    color: _isSpeaking ? AppColors.greenLight : Colors.white70,
                  ),
                ),
                onPressed: _isSpeaking ? _tts.stop : _speakResult,
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(widget.imageFile, fit: BoxFit.cover),
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.greenDark.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                  // Detection count badge
                  Positioned(
                    top: 60,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${plants.length} plant${plants.length > 1 ? 's' : ''} found',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                  // Plant name tags at bottom
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Row(
                      children: plants.asMap().entries.map((e) {
                        final isSelected = e.key == _selectedPlantIndex;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedPlantIndex = e.key),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(right: 6),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? _dotColors[e.key % _dotColors.length]
                                  : Colors.black54,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              e.value.name,
                              style: TextStyle(
                                color: isSelected
                                    ? AppColors.greenDark
                                    : Colors.white,
                                fontSize: 11,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w400,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Content ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Plant name + confidence
                  FadeInUp(
                    duration: const Duration(milliseconds: 500),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _getPlantName(plant),
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textDark,
                                ),
                              ),
                              Text(
                                plant.scientificName,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textMuted,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        ConfidenceBadge(confidence: plant.confidence),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Language selector
                  FadeInUp(
                    delay: const Duration(milliseconds: 100),
                    duration: const Duration(milliseconds: 500),
                    child: LanguageSelector(
                      selected: _selectedLanguage,
                      onChanged: (lang) {
                        setState(() => _selectedLanguage = lang);
                        if (widget.voiceEnabled) _speakResult();
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Description
                  FadeInUp(
                    delay: const Duration(milliseconds: 150),
                    duration: const Duration(milliseconds: 500),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.greenPale.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.greenLight.withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        plant.description,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textMuted,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Medicinal uses
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 500),
                    child: const _SectionTitle(title: 'MEDICINAL USES'),
                  ),
                  const SizedBox(height: 10),
                  FadeInUp(
                    delay: const Duration(milliseconds: 250),
                    duration: const Duration(milliseconds: 500),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: plant.medicinalUses
                          .map((use) => UseChip(label: use))
                          .toList(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Diseases cured
                  FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    duration: const Duration(milliseconds: 500),
                    child: const _SectionTitle(title: 'DISEASES TREATED'),
                  ),
                  const SizedBox(height: 10),
                  FadeInUp(
                    delay: const Duration(milliseconds: 350),
                    duration: const Duration(milliseconds: 500),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: plant.diseases
                          .map((d) => _DiseaseChip(label: d))
                          .toList(),
                    ),
                  ),

                  // ── Multi-plant list (shown if >1 detected) ──
                  if (plants.length > 1) ...[
                    const SizedBox(height: 24),
                    FadeInUp(
                      delay: const Duration(milliseconds: 400),
                      duration: const Duration(milliseconds: 500),
                      child: const _SectionTitle(title: 'ALL DETECTED PLANTS'),
                    ),
                    const SizedBox(height: 10),
                    ...plants.asMap().entries.map((e) => FadeInUp(
                          delay: Duration(
                              milliseconds: 450 + e.key * 80),
                          duration: const Duration(milliseconds: 400),
                          child: DetectedPlantRow(
                            name: _getPlantName(e.value),
                            confidence: e.value.confidence,
                            dotColor: _dotColors[e.key % _dotColors.length],
                            isSelected: e.key == _selectedPlantIndex,
                            onTap: () =>
                                setState(() => _selectedPlantIndex = e.key),
                          ),
                        )),
                  ],

                  const SizedBox(height: 24),

                  // Similar plants
                  FadeInUp(
                    delay: const Duration(milliseconds: 500),
                    duration: const Duration(milliseconds: 500),
                    child: const _SectionTitle(title: 'SIMILAR PLANTS'),
                  ),
                  const SizedBox(height: 10),
                  FadeInUp(
                    delay: const Duration(milliseconds: 550),
                    duration: const Duration(milliseconds: 500),
                    child: SizedBox(
                      height: 90,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: plant.similarPlants.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (_, i) => _SimilarPlantCard(
                          name: plant.similarPlants[i],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // View full details button
                  FadeInUp(
                    delay: const Duration(milliseconds: 600),
                    duration: const Duration(milliseconds: 500),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PlantDetailScreen(
                              plant: plant,
                              language: _selectedLanguage,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.info_outline_rounded),
                        label: const Text('View Full Details'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.greenMid,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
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

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 11,
        color: AppColors.textMuted,
        letterSpacing: 1.5,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _DiseaseChip extends StatelessWidget {
  final String label;
  const _DiseaseChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.amber.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.amber.withOpacity(0.4)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          color: AppColors.amber,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _SimilarPlantCard extends StatelessWidget {
  final String name;
  const _SimilarPlantCard({required this.name});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 80,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.eco_rounded, color: AppColors.greenMid, size: 28),
            const SizedBox(height: 6),
            Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
