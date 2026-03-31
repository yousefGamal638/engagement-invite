import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  final ScrollController _scrollController = ScrollController();
  Timer? _timer;
  Duration _timeLeft = const Duration();
  final DateTime _targetDate = DateTime(
    2026,
    4,
    18,
    14,
    30,
    0,
  ); // April 18, 2026, 2:30 PM

  @override
  void initState() {
    super.initState();
    _calculateTimeLeft();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _calculateTimeLeft();
    });

    // Auto-scroll elegant animation using actual screen height
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted && _scrollController.hasClients) {
          _scrollController.animateTo(
            MediaQuery.of(context).size.height * 0.85,
            duration: const Duration(milliseconds: 1500),
            curve: Curves.easeInOutQuint,
          );
        }
      });
    });
  }

  void _calculateTimeLeft() {
    final now = DateTime.now();
    setState(() {
      _timeLeft = _targetDate.difference(now);
      if (_timeLeft.isNegative) {
        _timeLeft = const Duration();
        _timer?.cancel();
      }
    });
  }

  Future<void> _launchMaps() async {
    const String lat = '29.949054';
    const String lng = '31.263404';
    final Uri googleMapsUrl = Uri.parse('comgooglemaps://?q=$lat,$lng');
    final Uri webUrl = Uri.parse('https://maps.google.com/?q=$lat,$lng');

    if (await canLaunchUrl(googleMapsUrl)) {
      await launchUrl(googleMapsUrl);
    } else {
      await launchUrl(webUrl, mode: LaunchMode.externalApplication);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildTimeCard(String value, String label) {
    return Container(
      width: 65,
      height: 75,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: GoogleFonts.cinzel(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: GoogleFonts.cinzel(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = _timeLeft.inDays;
    final hours = _timeLeft.inHours.remainder(24);
    final minutes = _timeLeft.inMinutes.remainder(60);
    final seconds = _timeLeft.inSeconds.remainder(60);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F3EE),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Stack(
            children: [
              // Background Flowers
              Positioned(
                top: -20,
                left: -20,
                child: Opacity(
                  opacity: 0.9,
                  child: Image.asset(
                    'assets/images/flower_top_left.png',
                    width: 280,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(width: 280, height: 280),
                  ),
                ),
              ),
              Positioned(
                top: 500,
                right: -30,
                child: Opacity(
                  opacity: 0.9,
                  child: Image.asset(
                    'assets/images/flower_right.png',
                    width: 220,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(width: 220, height: 220),
                  ),
                ),
              ),
              Positioned(
                bottom: -20,
                left: -30,
                child: Opacity(
                  opacity: 0.9,
                  child: Image.asset(
                    'assets/images/flower_bottom_left.png',
                    width: 250,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(width: 250, height: 250),
                  ),
                ),
              ),

              // Main Content
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Fullscreen Hero Section
                  SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Names
                        Padding(
                          padding: const EdgeInsets.only(left: 40.0),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              'Mahmoud',
                              style: GoogleFonts.pinyonScript(
                                fontSize: 64,
                                color: Colors.black87,
                                height: 0.8,
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 40.0),
                            child: Text(
                              '& Dareen',
                              style: GoogleFonts.pinyonScript(
                                fontSize: 64,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Invitation Text
                        Text(
                          'INVITE YOU TO CELEBRATE\nTHEIR ENGAGEMENT',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.cinzel(
                            fontSize: 12,
                            letterSpacing: 1.5,
                            color: Colors.black54,
                            height: 1.8,
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Date & Time
                        Text(
                          '18 . 4 . 2026',
                          style: GoogleFonts.cinzel(
                            fontSize: 22,
                            letterSpacing: 2.0,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          'AT 2:30 PM',
                          style: GoogleFonts.cinzel(
                            fontSize: 14,
                            letterSpacing: 1.5,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 80),

                        // Scroll Indicator
                        Column(
                          children: [
                            const Icon(
                              Icons.keyboard_double_arrow_down,
                              color: Colors.black54,
                              size: 24,
                              weight: 100,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'SCROLL TO EXPLORE',
                              style: GoogleFonts.cinzel(
                                fontSize: 10,
                                letterSpacing: 1.2,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Countdown Timer
                  Text(
                    'COUNTING DOWN TO',
                    style: GoogleFonts.cinzel(
                      fontSize: 12,
                      letterSpacing: 2.0,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'OUR SPECIAL DAY',
                    style: GoogleFonts.cinzel(
                      fontSize: 20,
                      letterSpacing: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildTimeCard(days.toString().padLeft(2, '0'), 'DAYS'),
                      _buildTimeCard(hours.toString().padLeft(2, '0'), 'HOURS'),
                      _buildTimeCard(
                        minutes.toString().padLeft(2, '0'),
                        'MINUTES',
                      ),
                      _buildTimeCard(
                        seconds.toString().padLeft(2, '0'),
                        'SECONDS',
                      ),
                    ],
                  ),

                  const SizedBox(height: 120),

                  // Venue Details
                  Text(
                    'VENUE DETAILS',
                    style: GoogleFonts.cinzel(
                      fontSize: 12,
                      letterSpacing: 2.0,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'JOIN US AT',
                    style: GoogleFonts.cinzel(
                      fontSize: 20,
                      letterSpacing: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Map & Address
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: GestureDetector(
                      onTap: _launchMaps,
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Static Map Image with Button overlay
                          Expanded(
                            flex: 1,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.asset(
                                    'assets/images/map.png',
                                    width: 380,
                                    height: 180,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Container(
                                              height: 300,
                                              color: Colors.grey[300],
                                              child: const Center(
                                                child: Icon(
                                                  Icons.map,
                                                  size: 50,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ),
                                  ),
                                ),
                                // Open Map Button overlay
                                ElevatedButton.icon(
                                  onPressed: _launchMaps,
                                  icon: const Icon(
                                    Icons.directions,
                                    color: Colors.white,
                                  ),
                                  label: Text(
                                    'GET DIRECTIONS',
                                    style: GoogleFonts.cinzel(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black87,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          // Address Details
                          Expanded(
                            flex: 1,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Lamour Palace',
                                    style: GoogleFonts.cinzel(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Marsa Alnahr Alkhaled',
                                    style: GoogleFonts.cinzel(
                                      fontSize: 12,
                                      color: Colors.black54,
                                      height: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Nile Corniche',
                                    style: GoogleFonts.cinzel(
                                      fontSize: 12,
                                      color: Colors.black54,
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

                  const SizedBox(height: 100),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
