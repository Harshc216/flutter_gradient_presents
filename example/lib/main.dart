import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gradient_presets/flutter_gradient_presets.dart';

void main() {
  // Set preferred orientation and system UI styles
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gradient Presets Showcase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff654ea3),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: const ShowcaseHome(),
    );
  }
}

class ShowcaseHome extends StatefulWidget {
  const ShowcaseHome({super.key});

  @override
  State<ShowcaseHome> createState() => _ShowcaseHomeState();
}

class _ShowcaseHomeState extends State<ShowcaseHome> {
  int _currentIndex = 0;
  int _buttonClickCount = 0;
  double _buttonRadius = 18.0;
  GradientCategory _selectedCategory = GradientCategory.purple;

  // A default preset used for interactive customization
  GradientPreset _selectedCustomPreset = PurpleGradients.galaxy;

  bool _isCustomizerExpanded = true;
  int _selectedColorIndex = 0;
  late List<Color> _customColors;

  final List<Color> _rainbowPalette = const [
    Color(0xffe53935), // Red
    Color(0xffd81b60), // Pink
    Color(0xff8e24aa), // Purple
    Color(0xff5e35b1), // Deep Purple
    Color(0xff3949ab), // Indigo
    Color(0xff1e88e5), // Blue
    Color(0xff039be5), // Light Blue
    Color(0xff00acc1), // Cyan
    Color(0xff00897b), // Teal
    Color(0xff43a047), // Green
    Color(0xff7cb342), // Light Green
    Color(0xffc0ca33), // Lime
    Color(0xfffdd835), // Yellow
    Color(0xffffb300), // Amber
    Color(0xfffb8c00), // Orange
    Color(0xfff4511e), // Deep Orange
    Color(0xff9e9e9e), // Grey
    Color(0xff212121), // Dark Grey
  ];

  @override
  void initState() {
    super.initState();
    _customColors = List.from(_selectedCustomPreset.colors);
    if (_customColors.length < 2) {
      if (_customColors.isEmpty) {
        _customColors = [const Color(0xff654ea3), const Color(0xffeaafc8)];
      } else {
        _customColors.add(_customColors.first);
      }
    }
  }

  GradientPreset get _activePreset {
    return GradientPreset(
      name: _selectedCustomPreset.name,
      colors: _customColors,
      begin: _selectedCustomPreset.begin,
      end: _selectedCustomPreset.end,
    );
  }

  Widget _buildColorSlot(int index, String label) {
    final isSelected = _selectedColorIndex == index;
    final color = _customColors[index];
    // ignore: deprecated_member_use
    final hex = '#${color.value.toRadixString(16).substring(2).toUpperCase()}';

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColorIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xfff0edf7) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xff654ea3) : Colors.grey[200]!,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: color.withOpacity(0.4),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  hex,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaletteColor(Color color) {
    final isCurrent = _customColors[_selectedColorIndex] == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          _customColors[_selectedColorIndex] = color;
          _selectedCustomPreset = GradientPreset(
            name: 'Custom',
            colors: List.from(_customColors),
            begin: _selectedCustomPreset.begin,
            end: _selectedCustomPreset.end,
          );
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isCurrent ? const Color(0xff654ea3) : Colors.white,
            width: isCurrent ? 3 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: isCurrent
            ? const Icon(
                Icons.check,
                color: Colors.white,
                size: 16,
              )
            : null,
      ),
    );
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showPresetDetails(GradientPreset preset, GradientCategory category) {
    // ignore: deprecated_member_use
    final colorsHex = preset.colors
        // ignore: deprecated_member_use
        .map((c) => '#${c.value.toRadixString(16).substring(2).toUpperCase()}')
        .join(', ');

    final codeSnippet =
        '''
// Usage of "${preset.name}" in your widget tree:
GradientButton(
  preset: ${category.displayName}Gradients.${_getPresetCamelCase(preset.name)},
  text: 'Tap Me',
  onPressed: () {},
)''';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    preset.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff232526),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      category.displayName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Live Gradient Preview Container
              GradientContainer(
                preset: preset,
                height: 120,
                borderRadius: BorderRadius.circular(16),
                child: const Center(
                  child: Text(
                    'Preview Container',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'HEX Colors',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      colorsHex,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy, size: 20),
                    tooltip: 'Copy Colors',
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: colorsHex));
                      _showToast('Colors copied to clipboard!');
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Code Snippet',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    Text(
                      codeSnippet,
                      style: const TextStyle(
                        color: Colors.greenAccent,
                        fontFamily: 'monospace',
                        fontSize: 12,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: IconButton(
                        icon: const Icon(
                          Icons.copy,
                          color: Colors.white70,
                          size: 18,
                        ),
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: codeSnippet));
                          _showToast('Code snippet copied!');
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _selectedCustomPreset = preset;
                    _customColors = List.from(preset.colors);
                    if (_customColors.length < 2) {
                      if (_customColors.isEmpty) {
                        _customColors = [const Color(0xff654ea3), const Color(0xffeaafc8)];
                      } else {
                        _customColors.add(_customColors.first);
                      }
                    }
                    _currentIndex = 0;
                  });
                  Navigator.pop(context);
                  _showToast('Preset applied to Sandbox!');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff654ea3),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Apply to Interactive Sandbox'),
              ),
            ],
          ),
        );
      },
    );
  }

  // Helper to get camelCase variable name of preset for snippets
  String _getPresetCamelCase(String name) {
    final words = name.toLowerCase().split(' ');
    if (words.isEmpty) return '';
    final buffer = StringBuffer(words[0]);
    for (int i = 1; i < words.length; i++) {
      buffer.write(words[i][0].toUpperCase() + words[i].substring(1));
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [_buildDashboardScreen(), _buildGalleryScreen()];

    return Scaffold(
      backgroundColor: const Color(0xfff7f9fc),
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.palette_outlined, color: Color(0xff654ea3)),
            SizedBox(width: 8),
            Text(
              'Gradient Presets',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(child: screens[_currentIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Interactive Sandbox',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_mosaic_outlined),
            selectedIcon: Icon(Icons.auto_awesome_mosaic),
            label: 'Presets Library',
          ),
        ],
      ),
    );
  }

  // SCREEN 1: Dashboard and Widget Customization Sandbox
  Widget _buildDashboardScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome / Hero Banner using GradientContainer
          GradientContainer(
            preset: _activePreset,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            borderRadius: BorderRadius.circular(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Active Preset: ${_activePreset.name}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Explore Custom Widgets',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Customize preset borders, check tap actions, and see live results instantly below!',
                  style: TextStyle(
                    color: Color(0xE6FFFFFF),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Customizer settings
          const Text(
            'Interactive Customizer',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xff232526),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey[200]!),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Border Radius',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text('${_buttonRadius.toInt()} px'),
                    ],
                  ),
                   Slider(
                    value: _buttonRadius,
                    min: 0,
                    max: 40,
                    divisions: 8,
                    onChanged: (val) {
                      setState(() {
                        _buttonRadius = val;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // 1. Showcase GradientButton
          const Text(
            '1. GradientButton Demo',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xff232526),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'GradientButton fills the button surface with a rich linear gradient and has built-in InkWell feedback.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Center(
            child: GradientButton(
              preset: _activePreset,
              text: 'Pressed $_buttonClickCount Times',
              borderRadius: _buttonRadius,
              onPressed: () {
                setState(() {
                  _buttonClickCount++;
                });
              },
            ),
          ),
          const SizedBox(height: 24),

          // 2. Showcase GradientCard
          const Text(
            '2. GradientCard Demo',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xff232526),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'GradientCard provides predefined styling with title and subtitle configurations, or custom child widgets.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),
          GradientCard(
            preset: _activePreset,
            title: 'Welcome Card',
            subtitle:
                'This is a premium card subtitle using ${_activePreset.name}.',
            onTap: () {
              _showToast('Tapped on GradientCard!');
            },
          ),
          const SizedBox(height: 24),

          // 3. Showcase GradientContainer
          const Text(
            '3. GradientContainer Demo',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xff232526),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'GradientContainer works as a standard container but styles its background with your chosen preset.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),
          GradientContainer(
            preset: _activePreset,
            padding: const EdgeInsets.all(20),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(_buttonRadius),
              bottomRight: Radius.circular(_buttonRadius),
            ),
            child: const Row(
              children: [
                Icon(Icons.stars, color: Colors.white, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Custom layout container with rounded opposite corners.',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // SCREEN 2: Presets Library Category Showcase
  Widget _buildGalleryScreen() {
    // Get list of presets for selected category using our extension method
    final presetsList = _selectedCategory.presets;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Dynamic Color Customizer header card
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Card(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey[200]!),
            ),
            child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                initiallyExpanded: _isCustomizerExpanded,
                onExpansionChanged: (expanded) {
                  setState(() {
                    _isCustomizerExpanded = expanded;
                  });
                },
                title: const Row(
                  children: [
                    Icon(Icons.tune, color: Color(0xff654ea3)),
                    SizedBox(width: 8),
                    Text(
                      'Dynamic Color Customizer',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xff232526),
                      ),
                    ),
                  ],
                ),
                subtitle: const Text(
                  'Fine-tune colors before applying to Sandbox',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Divider(),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildColorSlot(0, 'Start Color'),
                            const Icon(Icons.arrow_forward, color: Colors.grey, size: 20),
                            _buildColorSlot(1, 'End Color'),
                          ],
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Rainbow Palette:',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: _rainbowPalette
                              .map((color) => _buildPaletteColor(color))
                              .toList(),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                // Apply the custom colors as the active custom preset
                                _selectedCustomPreset = GradientPreset(
                                  name: 'Custom',
                                  colors: List.from(_customColors),
                                  begin: _selectedCustomPreset.begin,
                                  end: _selectedCustomPreset.end,
                                );
                                _currentIndex = 0; // Switch to Sandbox tab
                              });
                              _showToast('Custom colors applied to Sandbox!');
                            },
                            icon: const Icon(Icons.check_circle_outline, size: 18),
                            label: const Text('Apply Custom Colors to Sandbox'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff654ea3),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Horizontal Scroll Category selector
        Container(
          height: 60,
          color: Colors.white,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            itemCount: GradientCategory.values.length,
            itemBuilder: (context, index) {
              final cat = GradientCategory.values[index];
              final isSelected = cat == _selectedCategory;
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: FilterChip(
                  label: Text(
                    cat.displayName,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey[800],
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  selected: isSelected,
                  checkmarkColor: Colors.white,
                  selectedColor: const Color(0xff654ea3),
                  backgroundColor: Colors.grey[100],
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedCategory = cat;
                      });
                    }
                  },
                ),
              );
            },
          ),
        ),

        // Header detail listing the selected category info
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_selectedCategory.displayName} Gradients',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff232526),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Tap any preset below to open the details modal and copy code.',
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
            ],
          ),
        ),

        // Grid/List of items
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.3,
            ),
            itemCount: presetsList.length,
            itemBuilder: (context, index) {
              final preset = presetsList[index];
              return Card(
                elevation: 2,
                shadowColor: Colors.black12,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    // Gradient display background
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(gradient: preset.gradient),
                      ),
                    ),
                    // Glassmorphic overlay details banner at the bottom
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        color: const Color(0x8C000000),
                        child: Text(
                          preset.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    // Material ripple effect
                    Positioned.fill(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () =>
                              _showPresetDetails(preset, _selectedCategory),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
