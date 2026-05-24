import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../main.dart';

class ResultsPage extends StatefulWidget {
  const ResultsPage({super.key});

  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
  String _selectedLang = 'EN';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final accentColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : primaryColor),
          onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
        ),
        title: Row(
          children: [
            const Icon(Icons.travel_explore, size: 28),
            const SizedBox(width: 12),
            Text('TripTip', style: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w700, fontSize: 24, color: isDark ? Colors.white : primaryColor)),
          ],
        ),
        actions: [
          _buildNavButton(context, 'Trips'),
          _buildNavButton(context, 'Discover'),
          _buildNavButton(context, 'Community'),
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
                return DropdownMenuItem<String>(value: value, child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text(value, style: const TextStyle(fontFamily: 'Inter'))));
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
            // Header Title & Action Buttons
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(color: accentColor.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                            child: Text('AI GENERATED ITINERARY', style: TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 12, fontFamily: 'Inter', letterSpacing: 1.2)),
                          ),
                          Row(
                            children: [
                              OutlinedButton.icon(
                                onPressed: () => Navigator.of(context).pop(),
                                icon: const Icon(Icons.edit, size: 18),
                                label: const Text('Edit Plan', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold, fontSize: 16)),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: isDark ? Colors.white : primaryColor,
                                  side: BorderSide(color: isDark ? Colors.white38 : primaryColor.withOpacity(0.3)),
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                              ),
                              const SizedBox(width: 16),
                              ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.download, size: 18),
                                label: const Text('Download', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold, fontSize: 16)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Mediterranean Escape',
                        style: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w700, fontSize: MediaQuery.of(context).size.width > 800 ? 52 : 36, color: isDark ? Colors.white : primaryColor),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '7 Days across Athens, Santorini, and Mykonos',
                        style: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, fontSize: 22, color: isDark ? Colors.white70 : Colors.black87),
                      ),
                      const SizedBox(height: 48),

                      // Budget Dashboard with Donut Chart
                      Card(
                        elevation: 6,
                        shadowColor: Colors.black.withOpacity(0.1),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                        child: Padding(
                          padding: const EdgeInsets.all(36.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Total Estimated Budget', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w500, color: isDark ? Colors.white54 : Colors.black54, fontSize: 16)),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text('\$3,450.00', style: TextStyle(fontFamily: 'Outfit', fontSize: 48, color: accentColor, fontWeight: FontWeight.bold)),
                                  Text('2 Travelers • Flights & Hotels incl.', style: TextStyle(fontFamily: 'Inter', color: isDark ? Colors.white54 : Colors.black54, fontSize: 14)),
                                ],
                              ),
                              const SizedBox(height: 40),

                              // Pie Chart / Donut Chart & Legend
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final isWide = constraints.maxWidth > 650;
                                  final chart = SizedBox(
                                    width: 200,
                                    height: 200,
                                    child: Stack(
                                      children: [
                                        Center(
                                          child: CustomPaint(
                                            size: const Size(200, 200),
                                            painter: _BudgetDonutPainter(
                                              percentages: [42, 35, 14, 9],
                                              colors: [accentColor, primaryColor, Colors.amber, Colors.teal],
                                            ),
                                          ),
                                        ),
                                        Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text('Total', style: TextStyle(fontSize: 14, color: isDark ? Colors.white54 : Colors.black54, fontFamily: 'Inter')),
                                              const SizedBox(height: 4),
                                              Text('\$3.45k', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDark ? Colors.white : primaryColor, fontFamily: 'Outfit')),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );

                                  final legend = Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            _buildBudgetItem(context, 'Accommodation (42%)', '\$1,450', accentColor),
                                            _buildBudgetItem(context, 'Travel (35%)', '\$1,200', primaryColor),
                                          ],
                                        ),
                                        const SizedBox(height: 28),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            _buildBudgetItem(context, 'Restaurants (14%)', '\$480', Colors.amber),
                                            _buildBudgetItem(context, 'Activities (9%)', '\$320', Colors.teal),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );

                                  final colLegend = Column(
                                    children: [
                                      _buildBudgetItem(context, 'Accommodation (42%)', '\$1,450', accentColor),
                                      const SizedBox(height: 16),
                                      _buildBudgetItem(context, 'Travel (35%)', '\$1,200', primaryColor),
                                      const SizedBox(height: 16),
                                      _buildBudgetItem(context, 'Restaurants (14%)', '\$480', Colors.amber),
                                      const SizedBox(height: 16),
                                      _buildBudgetItem(context, 'Activities (9%)', '\$320', Colors.teal),
                                    ],
                                  );

                                  return isWide
                                      ? Row(
                                          children: [
                                            const SizedBox(width: 16),
                                            chart,
                                            const SizedBox(width: 64),
                                            legend,
                                          ],
                                        )
                                      : Column(
                                          children: [
                                            chart,
                                            const SizedBox(height: 40),
                                            colLegend,
                                          ],
                                        );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 56),

                      // Day 1: Athens
                      _buildDaySection(
                        context: context,
                        dayTitle: 'Day 1: July 12 - Athens Immersion',
                        dayTotal: '\$1,850',
                        weather: 'Sunny, 28°C',
                        isDark: isDark,
                        children: [
                          _buildTransportCard(context, isDark, primaryColor, accentColor, icon: Icons.flight_takeoff, type: 'Flight Suggested', route: 'JFK → ATH', provider: 'Aegean Airlines • Economy', price: '\$920.00', badge: 'Best price found'),
                          const SizedBox(height: 24),
                          _buildHotelCard(context, isDark, primaryColor, title: 'The Pinnacle Athens', price: '\$240/night', desc: 'Centrally located luxury suite with rooftop views of the Parthenon and walking access to historical plazas.', img: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=200&auto=format&fit=crop&q=80'),
                          const SizedBox(height: 28),
                          Text('Curated Activities', style: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, fontSize: 20, color: isDark ? Colors.white : primaryColor)),
                          const SizedBox(height: 16),
                          _buildActivityItem(context, isDark, 'Private Acropolis Tour', '\$85.00', '09:00 AM • 3 hours • Guided historical exploration of ancient landmarks', icon: Icons.museum, color: Colors.deepOrange),
                          _buildActivityItem(context, isDark, 'Dinner at Dionysos Zonar\'s', '\$120.00', '07:30 PM • Acropolis view table reserved for sunset', icon: Icons.restaurant, color: Colors.amber),
                          _buildActivityItem(context, isDark, 'Rooftop Cocktails', '\$45.00', '10:00 PM • A for Athens cocktail bar overlooking Monastiraki square', icon: Icons.local_bar, color: Colors.purpleAccent),
                        ],
                      ),
                      const SizedBox(height: 64),

                      // Day 2: Santorini
                      _buildDaySection(
                        context: context,
                        dayTitle: 'Day 2: July 13 - Santorini Caldera',
                        dayTotal: '\$850',
                        weather: 'Clear Breeze, 26°C',
                        isDark: isDark,
                        children: [
                          _buildTransportCard(context, isDark, primaryColor, accentColor, icon: Icons.sailing, type: 'High-Speed Ferry', route: 'ATH → JTR (Santorini)', provider: 'Seajets High Speed • VIP Seat', price: '\$180.00', badge: 'Fastest Route'),
                          const SizedBox(height: 24),
                          _buildHotelCard(context, isDark, primaryColor, title: 'Caldera Cliff Suites Oia', price: '\$420/night', desc: 'Whitewashed cave suite hanging over the volcanic caldera featuring a private infinity plunge pool.', img: 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=200&auto=format&fit=crop&q=80'),
                          const SizedBox(height: 28),
                          Text('Curated Activities', style: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, fontSize: 20, color: isDark ? Colors.white : primaryColor)),
                          const SizedBox(height: 16),
                          _buildActivityItem(context, isDark, 'Catamaran Caldera Cruise', '\$150.00', '11:00 AM • 5 hours • Includes hot springs swim and BBQ onboard', icon: Icons.directions_boat, color: Colors.lightBlue),
                          _buildActivityItem(context, isDark, 'Venetsanos Winery Tasting', '\$60.00', '05:30 PM • Volcanic wine pairing overlooking the cliffs', icon: Icons.wine_bar, color: Colors.deepPurple),
                          _buildActivityItem(context, isDark, 'Cliffside Dinner in Oia', '\$90.00', '08:30 PM • Reserved table for world-famous sunset viewing', icon: Icons.wb_twilight, color: Colors.orange),
                        ],
                      ),
                      const SizedBox(height: 64),

                      // Day 3: Mykonos
                      _buildDaySection(
                        context: context,
                        dayTitle: 'Day 3: July 14 - Mykonos Beaches',
                        dayTotal: '\$750',
                        weather: 'Warm Sunny, 27°C',
                        isDark: isDark,
                        children: [
                          _buildTransportCard(context, isDark, primaryColor, accentColor, icon: Icons.directions_boat, type: 'Island Ferry', route: 'JTR → JMK (Mykonos)', provider: 'Blue Star Ferries • Premium Lounge', price: '\$95.00', badge: 'Scenic Crossing'),
                          const SizedBox(height: 24),
                          _buildHotelCard(context, isDark, primaryColor, title: 'Myconian Luxury Resort', price: '\$380/night', desc: 'Boutique resort located right on Elia Beach with exclusive sunbeds and private beach club access.', img: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=200&auto=format&fit=crop&q=80'),
                          const SizedBox(height: 28),
                          Text('Curated Activities', style: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, fontSize: 20, color: isDark ? Colors.white : primaryColor)),
                          const SizedBox(height: 16),
                          _buildActivityItem(context, isDark, 'Super Paradise Beach Cabana', '\$80.00', '10:00 AM • All-day private VIP cabana rental with beach service', icon: Icons.beach_access, color: Colors.teal),
                          _buildActivityItem(context, isDark, 'Little Venice Walking Tour', '\$35.00', '04:00 PM • Guided stroll through historic alleys and windmills', icon: Icons.directions_walk, color: Colors.brown),
                          _buildActivityItem(context, isDark, 'Sunset Dinner at Scorpios', '\$160.00', '09:00 PM • Bohemian beachfront dining and ambient sunset ritual', icon: Icons.celebration, color: Colors.pinkAccent),
                        ],
                      ),
                      const SizedBox(height: 72),

                      // Ready to lock it in banner
                      Card(
                        elevation: 8,
                        shadowColor: accentColor.withOpacity(0.3),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [primaryColor, const Color(0xFF264345)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                            borderRadius: BorderRadius.circular(28),
                          ),
                          padding: const EdgeInsets.all(48),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text('Ready to lock it in?', style: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w700, fontSize: 36, color: Colors.white)),
                              const SizedBox(height: 16),
                              Text(
                                'Confirm your itinerary now to secure current prices. TripTip handles all flight bookings, hotel reservations, and syncs directly to your Google or Apple Calendar.',
                                style: TextStyle(fontFamily: 'Inter', fontSize: 18, color: Colors.white.withOpacity(0.85), height: 1.6),
                              ),
                              const SizedBox(height: 36),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: accentColor,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  ),
                                  child: const Text('Confirm & Book Itinerary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Inter')),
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
                      Text('© 2026 TripTip AI Travel Planner. All rights reserved.', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14, fontFamily: 'Inter')),
                      Row(
                        children: ['About Us', 'Privacy Policy', 'Terms of Service', 'Support'].map((l) => Padding(
                          padding: const EdgeInsets.only(left: 24),
                          child: TextButton(onPressed: () {}, style: TextButton.styleFrom(foregroundColor: Colors.white70), child: Text(l, style: const TextStyle(fontSize: 14, fontFamily: 'Inter'))),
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

  Widget _buildBudgetItem(BuildContext context, String label, String amount, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Container(width: 16, height: 16, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 14, color: isDark ? Colors.white54 : Colors.black54, fontFamily: 'Inter')),
            const SizedBox(height: 4),
            Text(amount, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Inter')),
          ],
        ),
      ],
    );
  }

  Widget _buildDaySection({required BuildContext context, required String dayTitle, required String dayTotal, required String weather, required bool isDark, required List<Widget> children}) {
    final primaryColor = Theme.of(context).primaryColor;
    final accentColor = Theme.of(context).colorScheme.secondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Text(dayTitle, style: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w700, fontSize: 32, color: isDark ? Colors.white : primaryColor))),
            const SizedBox(width: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(color: accentColor.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
              child: Text(dayTotal, style: TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 20, fontFamily: 'Inter')),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.wb_sunny, color: Colors.orange, size: 22),
            const SizedBox(width: 8),
            Text(weather, style: TextStyle(fontSize: 16, color: isDark ? Colors.white70 : Colors.black87, fontFamily: 'Inter')),
          ],
        ),
        const SizedBox(height: 28),
        ...children,
      ],
    );
  }

  Widget _buildTransportCard(BuildContext context, bool isDark, Color primaryColor, Color accentColor, {required IconData icon, required String type, required String route, required String provider, required String price, required String badge}) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(28.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: Icon(icon, color: primaryColor),
                ),
                const SizedBox(width: 16),
                Text(type, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor, fontFamily: 'Outfit')),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.green.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                  child: Text(badge, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12, fontFamily: 'Inter')),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(route, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Outfit')),
                      const SizedBox(height: 4),
                      Text(provider, style: TextStyle(fontSize: 16, color: isDark ? Colors.white60 : Colors.black54, fontFamily: 'Inter')),
                    ],
                  ),
                ),
                Text(price, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: accentColor, fontFamily: 'Inter')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHotelCard(BuildContext context, bool isDark, Color primaryColor, {required String title, required String price, required String desc, required String img}) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(28.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.teal.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.hotel, color: Colors.teal),
                ),
                const SizedBox(width: 16),
                const Text('Accommodation', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal, fontFamily: 'Outfit')),
              ],
            ),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 500;
                final imgWidget = ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(img, width: isWide ? 140 : double.infinity, height: 140, fit: BoxFit.cover),
                );
                final textWidget = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Outfit'))),
                        const SizedBox(width: 8),
                        Text(price, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryColor, fontFamily: 'Inter')),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(desc, style: TextStyle(fontSize: 16, color: isDark ? Colors.white70 : Colors.black87, height: 1.5, fontFamily: 'Inter')),
                  ],
                );
                return isWide ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [imgWidget, const SizedBox(width: 24), Expanded(child: textWidget)]) : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [imgWidget, const SizedBox(height: 16), textWidget]);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(BuildContext context, bool isDark, String title, String price, String details, {required IconData icon, required Color color}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF242828) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? const Color(0xFF2F3131) : const Color(0xFFE9EDEE)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Outfit')),
                const SizedBox(height: 6),
                Text(details, style: TextStyle(fontSize: 14, color: isDark ? Colors.white60 : Colors.black54, fontFamily: 'Inter')),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(price, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Inter')),
        ],
      ),
    );
  }
}

class _BudgetDonutPainter extends CustomPainter {
  final List<double> percentages;
  final List<Color> colors;

  _BudgetDonutPainter({required this.percentages, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(16, 16, size.width - 32, size.height - 32);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 24
      ..strokeCap = StrokeCap.round;

    double startAngle = -math.pi / 2; // Start from top (-90 degrees)

    for (int i = 0; i < percentages.length; i++) {
      final sweepAngle = (percentages[i] / 100) * 2 * math.pi;
      paint.color = colors[i];
      canvas.drawArc(rect, startAngle, sweepAngle - 0.08, false, paint); // gap between arcs
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
