import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';

class ProductionScreen extends ConsumerStatefulWidget {
  const ProductionScreen({super.key});

  @override
  ConsumerState<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends ConsumerState<ProductionScreen> {
  File? _image;
  bool _isOptimizing = false;
  String _selectedFunction = 'Deep Focus Work';
  String _selectedLighting = 'Natural';
  String _selectedLayout = 'Open';
  String _selectedMaterialFinish = 'Rustic';
  String _selectedShelfType = 'Wooden';
  String _selectedStorageContainer = 'Baskets';

  // Set for multiple additional elements
  final Set<String> _selectedAdditionalElements = {'Organizers'};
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
      backgroundColor: AppTheme.cream,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Workspace Studio'),
        border: null,
        backgroundColor: AppTheme.glassWhite,
      ),
      child: Stack(
        children: [
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= 800) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              _buildUploadSection(),
                              if (_currentStep == 2) ...[
                                const SizedBox(height: 32),
                                _buildFinalReview(),
                              ],
                            ],
                          ),
                        ),
                      ),
                      if (_currentStep >= 1)
                        Expanded(
                          flex: 1,
                          child: Container(
                            decoration: const BoxDecoration(
                              border: Border(
                                left: BorderSide(
                                  color: AppTheme.softBeige,
                                  width: 1,
                                ),
                              ),
                            ),
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildWorkspaceFunction(),
                                  const SizedBox(height: 32),
                                  _buildShelfTypes(),
                                  const SizedBox(height: 32),
                                  _buildStorageContainers(),
                                  const SizedBox(height: 32),
                                  _buildLightingTypes(),
                                  const SizedBox(height: 32),
                                  _buildLayouts(),
                                  const SizedBox(height: 32),
                                  _buildMaterialFinishes(),
                                  const SizedBox(height: 32),
                                  _buildAdditionalElements(),
                                  const SizedBox(height: 48),
                                  _buildOptimizeButton(),
                                  const SizedBox(height: 120),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                }

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildUploadSection(),
                      if (_currentStep >= 1) ...[
                        const SizedBox(height: 32),
                        _buildWorkspaceFunction(),
                        const SizedBox(height: 32),
                        _buildShelfTypes(),
                        const SizedBox(height: 32),
                        _buildStorageContainers(),
                        const SizedBox(height: 32),
                        _buildLightingTypes(),
                        const SizedBox(height: 32),
                        _buildLayouts(),
                        const SizedBox(height: 32),
                        _buildMaterialFinishes(),
                        const SizedBox(height: 32),
                        _buildAdditionalElements(),
                        const SizedBox(height: 48),
                        _buildOptimizeButton(),
                      ],
                      if (_currentStep == 2) ...[
                        const SizedBox(height: 32),
                        _buildFinalReview(),
                      ],
                      const SizedBox(height: 120),
                    ],
                  ),
                );
              },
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
          color: _image == null ? AppTheme.softBeige : null,
          image: _image != null
              ? DecorationImage(
                  image: FileImage(_image!),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    AppTheme.espresso.withValues(alpha: 0.2),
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
                    color: AppTheme.mochaBrown.withValues(alpha: 0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Upload Your Office Space',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.mochaBrown,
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
                        color: AppTheme.sageGreen.withValues(alpha: 0.3),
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
                            color: AppTheme.espresso,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Change Photo',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.espresso,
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
            children: {
              'Deep Focus Work': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Focus',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Executive Decision Space': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Executive',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Creative Design Studio': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Creative',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            },
            onValueChanged: (value) {
              if (value != null) setState(() => _selectedFunction = value);
            },
            backgroundColor: AppTheme.softBeige,
            thumbColor: AppTheme.cream,
          ),
        ),
      ],
    );
  }

  Widget _buildShelfTypes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Shelf Type'),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: CupertinoSlidingSegmentedControl<String>(
            groupValue: _selectedShelfType,
            children: {
              'Wooden': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Wooden',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Metal': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Metal',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Glass': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Glass',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            },
            onValueChanged: (value) {
              if (value != null) setState(() => _selectedShelfType = value);
            },
            backgroundColor: AppTheme.softBeige,
            thumbColor: AppTheme.cream,
          ),
        ),
      ],
    );
  }

  Widget _buildStorageContainers() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Storage Containers'),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: CupertinoSlidingSegmentedControl<String>(
            groupValue: _selectedStorageContainer,
            children: {
              'Jars': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Jars',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Baskets': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Baskets',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Bins': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Bins',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            },
            onValueChanged: (value) {
              if (value != null)
                setState(() => _selectedStorageContainer = value);
            },
            backgroundColor: AppTheme.softBeige,
            thumbColor: AppTheme.cream,
          ),
        ),
      ],
    );
  }

  Widget _buildLightingTypes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Lighting Type'),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: CupertinoSlidingSegmentedControl<String>(
            groupValue: _selectedLighting,
            children: {
              'Natural': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Natural',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'LED': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'LED',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            },
            onValueChanged: (value) {
              if (value != null) setState(() => _selectedLighting = value);
            },
            backgroundColor: AppTheme.softBeige,
            thumbColor: AppTheme.cream,
          ),
        ),
      ],
    );
  }

  Widget _buildLayouts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Layout'),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: CupertinoSlidingSegmentedControl<String>(
            groupValue: _selectedLayout,
            children: {
              'Open': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Open',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Enclosed': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Enclosed',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Tiered': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Tiered',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            },
            onValueChanged: (value) {
              if (value != null) setState(() => _selectedLayout = value);
            },
            backgroundColor: AppTheme.softBeige,
            thumbColor: AppTheme.cream,
          ),
        ),
      ],
    );
  }

  Widget _buildMaterialFinishes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Material Finish'),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: CupertinoSlidingSegmentedControl<String>(
            groupValue: _selectedMaterialFinish,
            children: {
              'Rustic': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Rustic',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              'Modern': Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Modern',
                  style: GoogleFonts.inter(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            },
            onValueChanged: (value) {
              if (value != null)
                setState(() => _selectedMaterialFinish = value);
            },
            backgroundColor: AppTheme.softBeige,
            thumbColor: AppTheme.cream,
          ),
        ),
      ],
    );
  }

  Widget _buildAdditionalElements() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Additional Elements'),
        const SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.none,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (_selectedAdditionalElements.contains('Labels')) {
                      _selectedAdditionalElements.remove('Labels');
                    } else {
                      _selectedAdditionalElements.add('Labels');
                    }
                  });
                },
                child: _buildFurnitureItem(
                  'Labels',
                  CupertinoIcons.tag,
                  _selectedAdditionalElements.contains('Labels'),
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (_selectedAdditionalElements.contains('Organizers')) {
                      _selectedAdditionalElements.remove('Organizers');
                    } else {
                      _selectedAdditionalElements.add('Organizers');
                    }
                  });
                },
                child: _buildFurnitureItem(
                  'Organizers',
                  CupertinoIcons.tray,
                  _selectedAdditionalElements.contains('Organizers'),
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (_selectedAdditionalElements.contains(
                      'Decorative Accents',
                    )) {
                      _selectedAdditionalElements.remove('Decorative Accents');
                    } else {
                      _selectedAdditionalElements.add('Decorative Accents');
                    }
                  });
                },
                child: _buildFurnitureItem(
                  'Decorative Accents',
                  CupertinoIcons.sparkles,
                  _selectedAdditionalElements.contains('Decorative Accents'),
                ),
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
        color: isSelected ? AppTheme.sageGreen : AppTheme.softBeige,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: AppTheme.sageGreen.withValues(alpha: 0.3),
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
            color: isSelected ? AppTheme.cream : AppTheme.mochaBrown,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isSelected ? AppTheme.cream : AppTheme.espresso,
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
        color: AppTheme.espresso,
        borderRadius: BorderRadius.circular(16),
        padding: const EdgeInsets.symmetric(vertical: 20),
        onPressed: _currentStep == 1 ? _runOptimization : null,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(CupertinoIcons.wand_stars, color: AppTheme.cream),
            const SizedBox(width: 12),
            Text(
              'Optimize Workspace',
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: AppTheme.cream,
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
                border: Border.all(color: AppTheme.sageGreen, width: 8),
              ),
              child: Center(
                child: Text(
                  '94',
                  style: GoogleFonts.inter(
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.espresso,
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
              color: AppTheme.sageGreen,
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
              child: Text(
                'Save Workspace Design',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.cream,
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
          style: GoogleFonts.inter(fontSize: 15, color: AppTheme.mochaBrown),
        ),
        Text(
          '$score/100',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppTheme.espresso,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: AppTheme.mochaBrown.withValues(alpha: 0.7),
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildOptimizationOverlay() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 300),
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: Container(
        color: AppTheme.espresso.withValues(alpha: 0.5),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CupertinoActivityIndicator(
                  radius: 20,
                  color: AppTheme.cream,
                ),
                const SizedBox(height: 32),
                Text(
                  'Optimizing your workspace...',
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.cream,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Aligning desk position\nActivating lighting models\nCalculating ergonomic flow',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: AppTheme.cream.withValues(alpha: 0.6),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FurnitureItemButton extends StatefulWidget {
  final String title;
  final IconData icon;
  final bool isSelected;

  const _FurnitureItemButton({
    required this.title,
    required this.icon,
    required this.isSelected,
  });

  @override
  State<_FurnitureItemButton> createState() => _FurnitureItemButtonState();
}

class _FurnitureItemButtonState extends State<_FurnitureItemButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isHovered = true),
      onTapUp: (_) => setState(() => _isHovered = false),
      onTapCancel: () => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          width: 100,
          decoration: BoxDecoration(
            color: widget.isSelected ? AppTheme.sageGreen : AppTheme.softBeige,
            borderRadius: BorderRadius.circular(20),
            boxShadow: widget.isSelected
                ? [
                    BoxShadow(
                      color: AppTheme.sageGreen.withValues(alpha: 0.3),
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
                widget.icon,
                size: 32,
                color: widget.isSelected ? AppTheme.cream : AppTheme.mochaBrown,
              ),
              const SizedBox(height: 12),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: widget.isSelected ? AppTheme.cream : AppTheme.espresso,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
