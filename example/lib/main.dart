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
                  });
                  Navigator.pop(context);
                  _showToast('Preset applied to Customizer!');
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
            preset: _selectedCustomPreset,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            borderRadius: BorderRadius.circular(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Active Preset: ${_selectedCustomPreset.name}',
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
                  const Divider(),
                  const SizedBox(height: 8),
                  const Text(
                    'Preset Sandbox Color Palette:',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: _selectedCustomPreset.colors.map((color) {
                      // ignore: deprecated_member_use
                      final hex =
                          '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
                      return Container(
                        margin: const EdgeInsets.only(right: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.black12),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              hex,
                              style: const TextStyle(
                                fontSize: 12,
                                fontFamily: 'monospace',
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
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
              preset: _selectedCustomPreset,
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
            preset: _selectedCustomPreset,
            title: 'Welcome Card',
            subtitle:
                'This is a premium card subtitle using ${_selectedCustomPreset.name}.',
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
            preset: _selectedCustomPreset,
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
