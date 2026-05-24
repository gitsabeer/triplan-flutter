import 'package:flutter/material.dart';
import '../main.dart';
import 'loading_screen.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  
  DateTimeRange? _selectedDateRange;
  String _selectedTravelers = '2 Travelers (Couple)';
  Set<String> _selectedVibes = {'Beaches, Sun & Island Hopping', 'Foodie & Local Culinary'};
  String _selectedLang = 'EN';

  final List<String> _travelerOptions = [
    '1 Solo Traveler',
    '2 Travelers (Couple)',
    '3 Travelers',
    '4 Travelers (Family)',
    '5+ Travelers (Group)',
  ];

  final List<String> _allVibeOptions = [
    'Beaches, Sun & Island Hopping',
    'History, Ancient Ruins & Culture',
    'Foodie & Local Culinary',
    'Adventure, Hiking & Nature',
    'Luxury & Relaxing Retreat',
    'Nightlife & Beach Clubs',
    'Photography & Scenic Spots',
  ];

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  void _startSearch() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const LoadingScreen()),
    );
  }

  Future<void> _pickDateRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: _selectedDateRange ?? DateTimeRange(start: now.add(const Duration(days: 14)), end: now.add(const Duration(days: 21))),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      builder: (context, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: isDark
                ? ColorScheme.dark(primary: Theme.of(context).colorScheme.secondary, surface: const Color(0xFF242828))
                : ColorScheme.light(primary: Theme.of(context).primaryColor, surface: Colors.white),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && mounted) {
      setState(() => _selectedDateRange = picked);
    }
  }

  Future<void> _showVibesMultiSelectDialog() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final accentColor = Theme.of(context).colorScheme.secondary;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: isDark ? const Color(0xFF242828) : Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: Text('Select Interests & Vibes', style: TextStyle(color: isDark ? Colors.white : primaryColor, fontWeight: FontWeight.bold)),
              content: SizedBox(
                width: 400,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: _allVibeOptions.map((vibe) {
                      final isSelected = _selectedVibes.contains(vibe);
                      return CheckboxListTile(
                        activeColor: accentColor,
                        checkColor: Colors.white,
                        title: Text(vibe, style: TextStyle(fontSize: 16, color: isDark ? Colors.white : Colors.black87)),
                        value: isSelected,
                        onChanged: (bool? checked) {
                          setDialogState(() {
                            if (checked == true) {
                              _selectedVibes.add(vibe);
                            } else {
                              _selectedVibes.remove(vibe);
                            }
                          });
                          setState(() {});
                        },
                      );
                    }).toList(),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(foregroundColor: accentColor),
                  child: const Text('Done', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final accentColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.travel_explore, size: 28),
            const SizedBox(width: 12),
            Text('TripTip', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 24, color: isDark ? Colors.white : primaryColor)),
          ],
        ),
        actions: [
          _buildNavButton(context, 'Destinations'),
          _buildNavButton(context, 'Experiences'),
          _buildNavButton(context, 'Journal'),
          const SizedBox(width: 24),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedLang,
              icon: Icon(Icons.language, color: isDark ? Colors.white : primaryColor),
              dropdownColor: Theme.of(context).cardTheme.color,
              style: TextStyle(color: isDark ? Colors.white : primaryColor, fontFamily: 'Inter', fontWeight: FontWeight.bold),
              onChanged: (String? newValue) {
                if (newValue != null) setState(() => _selectedLang = newValue);
              },
              items: <String>['EN', 'FR', 'ES', 'DE', 'JA']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(value: value, child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text(value)));
              }).toList(),
            ),
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode, color: isDark ? Colors.white : primaryColor),
            onPressed: () => TripTipApp.of(context).toggleTheme(),
          ),
          const SizedBox(width: 24),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 64),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(color: accentColor.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                        child: Text('AI TRAVEL PLANNER', style: TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Travel planning, reimagined for the modern explorer.',
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              fontSize: MediaQuery.of(context).size.width > 800 ? 56 : 38,
                              height: 1.1,
                              color: isDark ? Colors.white : primaryColor,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'TripTip uses advanced AI to craft personalized itineraries that balance iconic sights with hidden local gems. Your next story starts with a single click.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 20, color: isDark ? Colors.white70 : Colors.black54, height: 1.5),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 56),

                      // Interactive Trip Form Card
                      Card(
                        elevation: 12,
                        shadowColor: Colors.black.withOpacity(0.15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                        child: Padding(
                          padding: const EdgeInsets.all(36.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text('Where is your next adventure?', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 24, color: isDark ? Colors.white : primaryColor)),
                              const SizedBox(height: 28),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final isWide = constraints.maxWidth > 600;
                                  final fromField = _buildInputField(controller: _fromController, label: 'From Location', hint: 'e.g. New York (JFK)', icon: Icons.flight_takeoff);
                                  final toField = _buildInputField(controller: _toController, label: 'To Destination', hint: 'e.g. Athens, Greece', icon: Icons.location_on);
                                  return isWide
                                      ? Row(children: [Expanded(child: fromField), const SizedBox(width: 20), Expanded(child: toField)])
                                      : Column(children: [fromField, const SizedBox(height: 20), toField]);
                                },
                              ),
                              const SizedBox(height: 20),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final isWide = constraints.maxWidth > 600;
                                  final dateField = _buildDateRangeField(label: 'Travel Dates', icon: Icons.calendar_month);
                                  final travelersField = _buildTravelersDropdownField(label: 'Number of Travelers', icon: Icons.group);
                                  return isWide
                                      ? Row(children: [Expanded(child: dateField), const SizedBox(width: 20), Expanded(child: travelersField)])
                                      : Column(children: [dateField, const SizedBox(height: 20), travelersField]);
                                },
                              ),
                              const SizedBox(height: 20),
                              _buildVibesMultiSelectField(label: 'Interests & Vibes (Multi-select)', icon: Icons.favorite),
                              const SizedBox(height: 36),
                              ElevatedButton(
                                onPressed: _startSearch,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: accentColor,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 24),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  elevation: 4,
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.auto_awesome, size: 24),
                                    SizedBox(width: 12),
                                    Text('Generate AI Itinerary', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Inter')),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Value Props / Stats section
            Container(
              color: isDark ? const Color(0xFF191B1B) : const Color(0xFFEFF3F3),
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 72),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth > 800;
                      final items = [
                        _buildFeatureProp(context, isDark, primaryColor, 'Curated Experiences', 'Discover the soul of every destination with hand-picked activities that align with your unique interests.', Icons.explore),
                        _buildFeatureProp(context, isDark, primaryColor, 'Intelligent Logistics', 'We handle the timing, routes, and bookings so you can focus on the moments that matter.', Icons.schedule),
                        _buildStatProp(context, isDark, primaryColor, accentColor, '98%', 'Plan Accuracy'),
                        _buildStatProp(context, isDark, primaryColor, accentColor, '24/7 Support', 'Global assistance wherever you wander.'),
                      ];
                      return isWide
                          ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: items.map((i) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: i))).toList())
                          : Column(children: items.map((i) => Padding(padding: const EdgeInsets.only(bottom: 36), child: i)).toList());
                    },
                  ),
                ),
              ),
            ),

            // Trending Destinations
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 80),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Inspiration for your next TripTip', style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 36, color: isDark ? Colors.white : primaryColor)),
                                const SizedBox(height: 8),
                                Text('Trending destinations planned by our AI this week.', style: TextStyle(fontSize: 18, color: isDark ? Colors.white70 : Colors.black54)),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(foregroundColor: accentColor),
                            child: const Row(children: [Text('View All Destinations', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), SizedBox(width: 8), Icon(Icons.arrow_forward)]),
                          ),
                        ],
                      ),
                      const SizedBox(height: 48),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isWide = constraints.maxWidth > 800;
                          final cards = [
                            _buildDestinationCard(context, isDark, 'Venice, Italy', 'A 5-day journey through the winding canals and hidden art ateliers of the Floating City.', 'https://images.unsplash.com/photo-1514565131-fce0801e5785?w=600&auto=format&fit=crop&q=80'),
                            _buildDestinationCard(context, isDark, 'Yosemite, USA', 'Escape into the wild with a curated trekking itinerary focusing on the valley\'s most majestic peaks.', 'https://images.unsplash.com/photo-1426604966848-d7adac902bff?w=600&auto=format&fit=crop&q=80'),
                            _buildDestinationCard(context, isDark, 'Kyoto, Japan', 'Savor the seasons with a 4-day culinary deep-dive into Japan\'s ancient capital and its tea traditions.', 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=600&auto=format&fit=crop&q=80'),
                          ];
                          return isWide
                              ? Row(children: cards.map((c) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: c))).toList())
                              : Column(children: cards.map((c) => Padding(padding: const EdgeInsets.only(bottom: 32), child: c)).toList());
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Footer
            Container(
              color: isDark ? const Color(0xFF0A0C0C) : const Color(0xFF1E2020),
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 48),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('© 2026 TripTip. Effortless exploration.', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14)),
                      Row(
                        children: ['Privacy', 'Terms', 'Sitemap', 'Contact'].map((l) => Padding(
                          padding: const EdgeInsets.only(left: 24),
                          child: TextButton(onPressed: () {}, style: TextButton.styleFrom(foregroundColor: Colors.white70), child: Text(l, style: const TextStyle(fontSize: 14))),
                        )).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(foregroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Theme.of(context).primaryColor),
        child: Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w500)),
      ),
    );
  }

  Widget _buildInputField({required TextEditingController controller, required String label, required String hint, required IconData icon}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Inter', color: isDark ? Colors.white70 : Colors.black87)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          style: TextStyle(fontSize: 16, color: isDark ? Colors.white : Colors.black87),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.black38),
            prefixIcon: Icon(icon, color: Theme.of(context).colorScheme.secondary),
            filled: true,
            fillColor: isDark ? const Color(0xFF242828) : const Color(0xFFF0F4F4),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Theme.of(context).colorScheme.secondary, width: 2)),
          ),
        ),
      ],
    );
  }

  Widget _buildDateRangeField({required String label, required IconData icon}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dateStr = _selectedDateRange == null
        ? 'Select Date Range'
        : '${_formatDate(_selectedDateRange!.start)} - ${_formatDate(_selectedDateRange!.end)}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Inter', color: isDark ? Colors.white70 : Colors.black87)),
        const SizedBox(height: 8),
        InkWell(
          onTap: _pickDateRange,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF242828) : const Color(0xFFF0F4F4),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.secondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    dateStr,
                    style: TextStyle(fontSize: 16, color: _selectedDateRange == null ? (isDark ? Colors.white38 : Colors.black38) : (isDark ? Colors.white : Colors.black87), fontFamily: 'Inter'),
                  ),
                ),
                Icon(Icons.calendar_today, size: 18, color: isDark ? Colors.white54 : Colors.black54),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTravelersDropdownField({required String label, required IconData icon}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Inter', color: isDark ? Colors.white70 : Colors.black87)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF242828) : const Color(0xFFF0F4F4),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.secondary),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedTravelers,
                    dropdownColor: isDark ? const Color(0xFF242828) : Colors.white,
                    isExpanded: true,
                    icon: Icon(Icons.arrow_drop_down, color: isDark ? Colors.white54 : Colors.black54),
                    style: TextStyle(fontSize: 16, color: isDark ? Colors.white : Colors.black87, fontFamily: 'Inter'),
                    onChanged: (String? newValue) {
                      if (newValue != null) setState(() => _selectedTravelers = newValue);
                    },
                    items: _travelerOptions.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, overflow: TextOverflow.ellipsis),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVibesMultiSelectField({required String label, required IconData icon}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accentColor = Theme.of(context).colorScheme.secondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Inter', color: isDark ? Colors.white70 : Colors.black87)),
        const SizedBox(height: 8),
        InkWell(
          onTap: _showVibesMultiSelectDialog,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF242828) : const Color(0xFFF0F4F4),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(icon, color: accentColor),
                const SizedBox(width: 12),
                Expanded(
                  child: _selectedVibes.isEmpty
                      ? Text('Select interests & vibes...', style: TextStyle(fontSize: 16, color: isDark ? Colors.white38 : Colors.black38, fontFamily: 'Inter'))
                      : Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _selectedVibes.map((vibe) {
                            return Chip(
                              backgroundColor: accentColor.withOpacity(0.15),
                              side: BorderSide.none,
                              label: Text(vibe, style: TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 13)),
                              deleteIconColor: accentColor,
                              onDeleted: () => setState(() => _selectedVibes.remove(vibe)),
                            );
                          }).toList(),
                        ),
                ),
                Icon(Icons.add_circle_outline, color: isDark ? Colors.white54 : Colors.black54),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureProp(BuildContext context, bool isDark, Color primaryColor, String title, String desc, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Theme.of(context).colorScheme.secondary.withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
          child: Icon(icon, color: Theme.of(context).colorScheme.secondary, size: 32),
        ),
        const SizedBox(height: 24),
        Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 24, color: isDark ? Colors.white : primaryColor)),
        const SizedBox(height: 12),
        Text(desc, style: TextStyle(fontSize: 16, color: isDark ? Colors.white70 : Colors.black54, height: 1.5)),
      ],
    );
  }

  Widget _buildStatProp(BuildContext context, bool isDark, Color primaryColor, Color accentColor, String stat, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(stat, style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 48, color: accentColor)),
        const SizedBox(height: 12),
        Text(label, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22, color: isDark ? Colors.white : primaryColor)),
      ],
    );
  }

  Widget _buildDestinationCard(BuildContext context, bool isDark, String title, String desc, String img) {
    return Card(
      elevation: 6,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 240,
            child: Image.network(img, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(28.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 24)),
                const SizedBox(height: 12),
                Text(desc, style: TextStyle(fontSize: 16, color: isDark ? Colors.white70 : Colors.black54, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
