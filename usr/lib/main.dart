import 'package:flutter/material.dart';

void main() {
  runApp(const PremiumApp());
}

class PremiumApp extends StatelessWidget {
  const PremiumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Premium Experience',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFFD4AF37), // Metallic Gold
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4AF37),
          secondary: Color(0xFFF3E5AB), // Vanilla
          surface: Color(0xFF1E1E1E),
        ),
        fontFamily: 'Georgia', // Serif font for elegance
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PremiumModesScreen(),
      },
    );
  }
}

class PremiumModesScreen extends StatelessWidget {
  const PremiumModesScreen({super.key});

  final List<Map<String, dynamic>> _modes = const [
    {
      'title': 'Diamond',
      'subtitle': 'The Ultimate Experience',
      'icon': Icons.diamond_outlined,
      'color': Color(0xFFE0F7FA), // Diamond/Ice
    },
    {
      'title': 'Platinum',
      'subtitle': 'Exceptional Performance',
      'icon': Icons.star_border,
      'color': Color(0xFFE5E4E2), // Platinum
    },
    {
      'title': 'Gold',
      'subtitle': 'Luxurious Standard',
      'icon': Icons.workspace_premium_outlined,
      'color': Color(0xFFD4AF37), // Gold
    },
    {
      'title': 'Silver',
      'subtitle': 'Refined Elegance',
      'icon': Icons.shield_outlined,
      'color': Color(0xFFC0C0C0), // Silver
    },
    {
      'title': 'Bronze',
      'subtitle': 'Classic Foundation',
      'icon': Icons.military_tech_outlined,
      'color': Color(0xFFCD7F32), // Bronze
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 150.0,
              floating: false,
              pinned: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                title: const Text(
                  'S E L E C T   M O D E',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2.0,
                  ),
                ),
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF000000),
                        Color(0xFF121212),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final mode = _modes[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 20.0),
                      child: _buildModeCard(
                        title: mode['title'],
                        subtitle: mode['subtitle'],
                        icon: mode['icon'],
                        iconColor: mode['color'],
                      ),
                    );
                  },
                  childCount: _modes.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModeCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFD4AF37).withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD4AF37).withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Action when tapped
          },
          splashColor: const Color(0xFFD4AF37).withOpacity(0.2),
          highlightColor: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: iconColor.withOpacity(0.1),
                    border: Border.all(
                      color: iconColor.withOpacity(0.5),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: 32,
                    color: iconColor,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: const Color(0xFFD4AF37).withOpacity(0.7),
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
