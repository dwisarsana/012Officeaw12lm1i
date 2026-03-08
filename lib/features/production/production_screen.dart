import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../core/theme/app_theme.dart';

class ProductionScreen extends ConsumerStatefulWidget {
  const ProductionScreen({super.key});

  @override
  ConsumerState<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends ConsumerState<ProductionScreen> {
  File? _image;
  bool _isOptimizing = false;
  double _lightLevel = 50;
  double _minimalismLevel = 50;
  String _selectedFunction = 'Deep Focus Work';
  int _currentStep = 0; // 0: Upload, 1: Configure, 2: Reveal

  final _picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _currentStep = 1;
      });
    }
  }

  void _runOptimization() {
    setState(() {
      _isOptimizing = true;
    });

    // Simulate optimization process
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isOptimizing = false;
          _currentStep = 2; // Move to reveal
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.pearlWhite,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Workspace Studio'),
        border: null,
        backgroundColor: AppTheme.glassWhite,
      ),
      child: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildUploadSection(),

                  if (_currentStep >= 1) ...[
                    const SizedBox(height: 32),
                    _buildWorkspaceFunction(),
                    const SizedBox(height: 32),
                    _buildLightingControls(),
                    const SizedBox(height: 32),
                    _buildEnvironmentControls(),
                    const SizedBox(height: 32),
                    _buildFurnitureStudio(),
                    const SizedBox(height: 48),
                    _buildOptimizeButton(),
                  ],

                  if (_currentStep == 2) ...[
                    const SizedBox(height: 32),
                    _buildFinalReview(),
                  ],

                  const SizedBox(height: 120), // Bottom padding
                ],
              ),
            ),
          ),
          if (_isOptimizing) _buildOptimizationOverlay(),
        ],
      ),
    );
  }

  Widget _buildUploadSection() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: double.infinity,
        height: 240,
        decoration: AppTheme.cardDecoration.copyWith(
          color: _image == null ? AppTheme.softGraphite : null,
          image: _image != null
              ? DecorationImage(
                  image: FileImage(_image!),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    AppTheme.deepCharcoal.withValues(alpha: 0.2),
                    BlendMode.darken,
                  ),
                )
              : null,
        ),
        clipBehavior: Clip.antiAlias,
        child: _image == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.camera_viewfinder,
                    size: 48,
                    color: AppTheme.slateGray.withValues(alpha: 0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Upload Your Office Space',
                    style: TextStyle(
                      fontFamily: '.SF Pro Display',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.slateGray,
                    ),
                  ),
                ],
              )
            : Stack(
                children: [
                  // Blueprint overlay could go here
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppTheme.steelBlue.withValues(alpha: 0.3),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.glassWhite,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            CupertinoIcons.photo_on_rectangle,
                            size: 16,
                            color: AppTheme.deepCharcoal,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Change Photo',
                            style: TextStyle(
                              fontFamily: '.SF Pro Display',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.deepCharcoal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildWorkspaceFunction() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Workspace Purpose'),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: CupertinoSlidingSegmentedControl<String>(
            groupValue: _selectedFunction,
            children: const {
              'Deep Focus Work': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Focus',
                  style: TextStyle(
                    fontSize: 13,
                    fontFamily: '.SF Pro Display',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Executive Decision Space': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Executive',
                  style: TextStyle(
                    fontSize: 13,
                    fontFamily: '.SF Pro Display',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Creative Design Studio': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Creative',
                  style: TextStyle(
                    fontSize: 13,
                    fontFamily: '.SF Pro Display',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            },
            onValueChanged: (value) {
              if (value != null) setState(() => _selectedFunction = value);
            },
            backgroundColor: AppTheme.softGraphite,
            thumbColor: AppTheme.pearlWhite,
          ),
        ),
      ],
    );
  }

  Widget _buildLightingControls() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSectionTitle('Lighting Optimization'),
            Text(
              '${_lightLevel.toInt()}%',
              style: TextStyle(
                fontFamily: '.SF Pro Display',
                fontSize: 14,
                color: AppTheme.steelBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              CupertinoIcons.sun_min,
              color: AppTheme.slateGray.withValues(alpha: 0.5),
            ),
            Expanded(
              child: CupertinoSlider(
                value: _lightLevel,
                min: 0,
                max: 100,
                activeColor: AppTheme.steelBlue,
                onChanged: (value) => setState(() => _lightLevel = value),
              ),
            ),
            Icon(CupertinoIcons.sun_max_fill, color: AppTheme.slateGray),
          ],
        ),
      ],
    );
  }

  Widget _buildEnvironmentControls() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSectionTitle('Minimalism Level'),
            Text(
              '${_minimalismLevel.toInt()}%',
              style: TextStyle(
                fontFamily: '.SF Pro Display',
                fontSize: 14,
                color: AppTheme.steelBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              CupertinoIcons.circle_grid_3x3_fill,
              color: AppTheme.slateGray.withValues(alpha: 0.5),
            ),
            Expanded(
              child: CupertinoSlider(
                value: _minimalismLevel,
                min: 0,
                max: 100,
                activeColor: AppTheme.steelBlue,
                onChanged: (value) => setState(() => _minimalismLevel = value),
              ),
            ),
            Icon(CupertinoIcons.circle, color: AppTheme.slateGray),
          ],
        ),
      ],
    );
  }

  Widget _buildFurnitureStudio() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Furniture & Equipment'),
        const SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.none,
            children: [
              _buildFurnitureItem('Standing Desk', CupertinoIcons.table, true),
              const SizedBox(width: 16),
              _buildFurnitureItem(
                'Ergonomic Chair',
                CupertinoIcons.person_alt,
                false,
              ),
              const SizedBox(width: 16),
              _buildFurnitureItem(
                'Ultrawide Monitor',
                CupertinoIcons.desktopcomputer,
                true,
              ),
              const SizedBox(width: 16),
              _buildFurnitureItem(
                'Hidden Storage',
                CupertinoIcons.archivebox,
                false,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFurnitureItem(String title, IconData icon, bool isSelected) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.steelBlue : AppTheme.softGraphite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: AppTheme.steelBlue.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 32,
            color: isSelected ? AppTheme.pearlWhite : AppTheme.slateGray,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: '.SF Pro Display',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isSelected ? AppTheme.pearlWhite : AppTheme.deepCharcoal,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptimizeButton() {
    return SizedBox(
      width: double.infinity,
      child: CupertinoButton(
        color: AppTheme.deepCharcoal,
        borderRadius: BorderRadius.circular(16),
        padding: const EdgeInsets.symmetric(vertical: 20),
        onPressed: _currentStep == 1 ? _runOptimization : null,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(CupertinoIcons.wand_stars, color: AppTheme.pearlWhite),
            const SizedBox(width: 12),
            const Text(
              'Optimize Workspace',
              style: TextStyle(
                fontFamily: '.SF Pro Display',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: AppTheme.pearlWhite,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFinalReview() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('Workspace Efficiency Score'),
          const SizedBox(height: 16),
          Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.steelBlue, width: 8),
              ),
              child: Center(
                child: Text(
                  '94',
                  style: TextStyle(
                    fontFamily: '.SF Pro Display',
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.deepCharcoal,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          _buildScoreRow('Focus Productivity', 96),
          const SizedBox(height: 12),
          _buildScoreRow('Ergonomic Balance', 92),
          const SizedBox(height: 12),
          _buildScoreRow('Storage Optimization', 88),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              color: AppTheme.steelBlue,
              borderRadius: BorderRadius.circular(16),
              onPressed: () {
                // Save and reset
                setState(() {
                  _currentStep = 0;
                  _image = null;
                });

                showCupertinoDialog(
                  context: context,
                  builder: (context) => CupertinoAlertDialog(
                    title: const Text('Design Saved'),
                    content: const Text(
                      'Your new workspace design has been added to your archive.',
                    ),
                    actions: [
                      CupertinoDialogAction(
                        isDefaultAction: true,
                        child: const Text('OK'),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                );
              },
              child: const Text(
                'Save Workspace Design',
                style: TextStyle(
                  fontFamily: '.SF Pro Display',
                  fontWeight: FontWeight.w600,
                  color: AppTheme.pearlWhite,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreRow(String label, int score) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: '.SF Pro Display',
            fontSize: 15,
            color: AppTheme.slateGray,
          ),
        ),
        Text(
          '$score/100',
          style: TextStyle(
            fontFamily: '.SF Pro Display',
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppTheme.deepCharcoal,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: TextStyle(
        fontFamily: '.SF Pro Display',
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: AppTheme.slateGray.withValues(alpha: 0.7),
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildOptimizationOverlay() {
    return Container(
      color: AppTheme.deepCharcoal.withValues(alpha: 0.9),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CupertinoActivityIndicator(
              radius: 20,
              color: AppTheme.pearlWhite,
            ),
            const SizedBox(height: 32),
            Text(
              'Optimizing your workspace...',
              style: TextStyle(
                fontFamily: '.SF Pro Display',
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppTheme.pearlWhite,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Aligning desk position\nActivating lighting models\nCalculating ergonomic flow',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: '.SF Pro Display',
                fontSize: 14,
                color: AppTheme.pearlWhite.withValues(alpha: 0.6),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
