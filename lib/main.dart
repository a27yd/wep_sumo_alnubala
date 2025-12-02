import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'dart:ui' as ui;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Detect system language
    final systemLocale = ui.PlatformDispatcher.instance.locale;
    final isEnglish = systemLocale.languageCode == 'en';

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: isEnglish ? 'Sumo Al-Nublaa' : 'سمو النبلاء',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E1A),
        textTheme: GoogleFonts.cairoTextTheme(ThemeData.dark().textTheme),
      ),
      home: Directionality(
        textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
        child: LandingPage(isEnglish: isEnglish),
      ),
    );
  }
}

class LandingPage extends StatefulWidget {
  final bool isEnglish;

  const LandingPage({super.key, this.isEnglish = false});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();

  // Keys for each section
  final GlobalKey _contactKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            NavBar(
              isEnglish: widget.isEnglish,
              onNavTap: (section) {
                switch (section) {
                  case 'about':
                    _scrollToSection(_aboutKey);
                    break;
                  case 'services':
                    _scrollToSection(_servicesKey);
                    break;
                  case 'projects':
                    _scrollToSection(_projectsKey);
                    break;
                  case 'contact':
                    _scrollToSection(_contactKey);
                    break;
                }
              },
            ),
            HeroSection(
              isEnglish: widget.isEnglish,
              onContactPressed: () => _scrollToSection(_contactKey),
              onProjectsPressed: () => _scrollToSection(_projectsKey),
            ),
            AboutSection(key: _aboutKey, isEnglish: widget.isEnglish),
            GoalsSection(isEnglish: widget.isEnglish),
            ServicesSection(key: _servicesKey, isEnglish: widget.isEnglish),
            ProjectsSection(key: _projectsKey, isEnglish: widget.isEnglish),
            StatsSection(isEnglish: widget.isEnglish),
            ContactSection(key: _contactKey, isEnglish: widget.isEnglish),
            FooterSection(isEnglish: widget.isEnglish),
          ],
        ),
      ),
    );
  }
}

// Navigation Bar with hover effects
class NavBar extends StatelessWidget {
  final bool isEnglish;
  final Function(String)? onNavTap;

  const NavBar({super.key, this.isEnglish = false, this.onNavTap});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      color: const Color(0xFF0A0E1A),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/logo/لوكو القرية copy.png',
                  height: 60,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFB300), Color(0xFFFF8F00)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.apartment,
                        color: Color(0xFF0A0E1A),
                        size: 28,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEnglish ? 'Sumo Al-Nublaa' : 'سمو النبلاء',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    isEnglish ? 'General Contracting' : 'للمقاولات العامة',
                    style: const TextStyle(
                      color: Color(0xFFFFB300),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (isWide)
            Row(
              children: [
                _NavItem(
                  text: isEnglish ? 'Home' : 'الرئيسية',
                  isActive: true,
                  onTap: () {},
                ),
                _NavItem(
                  text: isEnglish ? 'About' : 'عن الشركة',
                  onTap: () => onNavTap?.call('about'),
                ),
                _NavItem(
                  text: isEnglish ? 'Services' : 'خدماتنا',
                  onTap: () => onNavTap?.call('services'),
                ),
                _NavItem(
                  text: isEnglish ? 'Projects' : 'مشاريعنا',
                  onTap: () => onNavTap?.call('projects'),
                ),
                _NavItem(
                  text: isEnglish ? 'Contact' : 'تواصل معنا',
                  onTap: () => onNavTap?.call('contact'),
                ),
              ],
            )
          else
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white, size: 28),
              onPressed: () {},
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String text;
  final bool isActive;
  final VoidCallback? onTap;

  const _NavItem({required this.text, this.isActive = false, this.onTap});

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color:
                widget.isActive || _isHovered
                    ? const Color(0xFFFFB300).withOpacity(0.15)
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color:
                  widget.isActive
                      ? const Color(0xFFFFB300)
                      : _isHovered
                      ? const Color(0xFFFFB300).withOpacity(0.5)
                      : Colors.transparent,
            ),
          ),
          child: Text(
            widget.text,
            style: TextStyle(
              color:
                  widget.isActive || _isHovered
                      ? const Color(0xFFFFB300)
                      : Colors.white70,
              fontSize: 15,
              fontWeight: widget.isActive ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

// Hero Section with animations
class HeroSection extends StatefulWidget {
  final bool isEnglish;
  final VoidCallback? onContactPressed;
  final VoidCallback? onProjectsPressed;

  const HeroSection({
    super.key,
    this.isEnglish = false,
    this.onContactPressed,
    this.onProjectsPressed,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _letterController;
  late AnimationController _gradientController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _letterController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    )..repeat();
    _gradientController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _letterController.dispose();
    _gradientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 40),
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.5,
          colors: [Color(0xFF1A237E), Color(0xFF0D1B3C), Color(0xFF0A0E1A)],
        ),
      ),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFB300).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: const Color(0xFFFFB300).withOpacity(0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFB300),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFFB300).withOpacity(0.6),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      widget.isEnglish
                          ? 'Leading Iraqi Construction Company'
                          : 'شركة مقاولات عراقية رائدة',
                      style: const TextStyle(
                        color: Color(0xFFFFD54F),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              // Animated Company Name
              Stack(
                alignment: Alignment.center,
                children: [
                  // Colorful gradient overlay moving behind text
                  AnimatedBuilder(
                    animation: _gradientController,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(
                          150 * (2 * _gradientController.value - 1),
                          0,
                        ),
                        child: Container(
                          width: 500,
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              center: Alignment.center,
                              radius: 0.8,
                              colors: [
                                const Color(
                                  0xFFFFB300,
                                ).withOpacity(0.5 * _gradientController.value),
                                const Color(
                                  0xFF00BCD4,
                                ).withOpacity(0.3 * _gradientController.value),
                                const Color(
                                  0xFFE91E63,
                                ).withOpacity(0.2 * _gradientController.value),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  // Animated Words
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children:
                        widget.isEnglish
                            ? [
                              _AnimatedWord(
                                word: 'Sumo',
                                index: 0,
                                totalWords: 3,
                                controller: _letterController,
                              ),
                              const SizedBox(width: 16),
                              _AnimatedWord(
                                word: 'Al-Nublaa',
                                index: 1,
                                totalWords: 3,
                                controller: _letterController,
                              ),
                              const SizedBox(width: 16),
                              _AnimatedWord(
                                word: 'Company',
                                index: 2,
                                totalWords: 3,
                                controller: _letterController,
                              ),
                            ]
                            : [
                              _AnimatedWord(
                                word: 'شركة',
                                index: 0,
                                totalWords: 3,
                                controller: _letterController,
                              ),
                              const SizedBox(width: 16),
                              _AnimatedWord(
                                word: 'سمو',
                                index: 1,
                                totalWords: 3,
                                controller: _letterController,
                              ),
                              const SizedBox(width: 16),
                              _AnimatedWord(
                                word: 'النبلاء',
                                index: 2,
                                totalWords: 3,
                                controller: _letterController,
                              ),
                            ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Animated subtitle
              AnimatedBuilder(
                animation: _letterController,
                builder: (context, child) {
                  return Opacity(
                    opacity:
                        0.6 +
                        0.4 * math.sin(_letterController.value * math.pi * 2),
                    child: Text(
                      widget.isEnglish
                          ? 'For General Contracting Ltd.'
                          : 'للمقاولات العامة المحدودة',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFFFFB300),
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),
              Text(
                widget.isEnglish
                    ? 'Building your dreams with Iraqi hands'
                    : 'نبني أحلامكم بأيدٍ عراقية',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _HoverButton(
                    text: widget.isEnglish ? 'Contact Us' : 'تواصل معنا',
                    isPrimary: true,
                    onPressed: widget.onContactPressed ?? () {},
                  ),
                  const SizedBox(width: 20),
                  _HoverButton(
                    text: widget.isEnglish ? 'Our Projects' : 'مشاريعنا',
                    isPrimary: false,
                    onPressed: widget.onProjectsPressed ?? () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Animated Word Widget (keeps Arabic text connected)
class _AnimatedWord extends StatelessWidget {
  final String word;
  final int index;
  final int totalWords;
  final AnimationController controller;

  const _AnimatedWord({
    required this.word,
    required this.index,
    required this.totalWords,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        // Calculate animation phase for this word
        final delay = index / totalWords;
        final phase = (controller.value - delay) % 1.0;

        // Opacity animation
        double opacity;
        if (phase < 0.1) {
          opacity = phase / 0.1;
        } else if (phase < 0.3) {
          opacity = 1.0;
        } else if (phase < 0.5) {
          opacity = 1.0 - ((phase - 0.3) / 0.2) * 0.6;
        } else {
          opacity = 0.4;
        }

        // Scale animation
        double scale = 1.0;
        if (phase < 0.1) {
          scale = 1.0 + (phase / 0.1) * 0.1;
        } else if (phase < 0.25) {
          scale = 1.1 - ((phase - 0.1) / 0.15) * 0.1;
        }

        // Vertical offset
        double yOffset = 0;
        if (phase < 0.1) {
          yOffset = -8 * (phase / 0.1);
        } else if (phase < 0.25) {
          yOffset = -8 + 8 * ((phase - 0.1) / 0.15);
        }

        // Glow intensity
        final glowOpacity = phase < 0.3 ? (0.3 - phase) / 0.3 : 0.0;

        return Transform.translate(
          offset: Offset(0, yOffset),
          child: Transform.scale(
            scale: scale,
            child: Text(
              word,
              style: TextStyle(
                color: Colors.white.withOpacity(opacity.clamp(0.0, 1.0)),
                fontSize: 60,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: const Color(
                      0xFFFFB300,
                    ).withOpacity(glowOpacity * 0.9),
                    blurRadius: 30,
                  ),
                  Shadow(
                    color: const Color(
                      0xFF00BCD4,
                    ).withOpacity(glowOpacity * 0.5),
                    blurRadius: 50,
                  ),
                  Shadow(
                    color: Colors.white.withOpacity(glowOpacity * 0.4),
                    blurRadius: 20,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Hover Button Widget
class _HoverButton extends StatefulWidget {
  final String text;
  final bool isPrimary;
  final VoidCallback onPressed;

  const _HoverButton({
    required this.text,
    required this.isPrimary,
    required this.onPressed,
  });

  @override
  State<_HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<_HoverButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
          decoration: BoxDecoration(
            gradient:
                widget.isPrimary
                    ? LinearGradient(
                      colors:
                          _isHovered
                              ? [
                                const Color(0xFFFF8F00),
                                const Color(0xFFFFB300),
                              ]
                              : [
                                const Color(0xFFFFB300),
                                const Color(0xFFFF8F00),
                              ],
                    )
                    : null,
            color: widget.isPrimary ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
            border:
                widget.isPrimary
                    ? null
                    : Border.all(
                      color:
                          _isHovered ? const Color(0xFFFFB300) : Colors.white54,
                      width: 2,
                    ),
            boxShadow:
                widget.isPrimary && _isHovered
                    ? [
                      BoxShadow(
                        color: const Color(0xFFFFB300).withOpacity(0.5),
                        blurRadius: 25,
                        offset: const Offset(0, 10),
                      ),
                    ]
                    : null,
          ),
          transform:
              _isHovered
                  ? Matrix4.translationValues(0, -3, 0)
                  : Matrix4.identity(),
          child: Text(
            widget.text,
            style: TextStyle(
              color:
                  widget.isPrimary
                      ? const Color(0xFF0A0E1A)
                      : _isHovered
                      ? const Color(0xFFFFB300)
                      : Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

// About Section
class AboutSection extends StatelessWidget {
  final bool isEnglish;
  const AboutSection({super.key, this.isEnglish = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: const Color(0xFF0D1117),
      child: Column(
        children: [
          Text(
            isEnglish ? 'About Us' : 'عن الشركة',
            style: const TextStyle(
              color: Color(0xFFFFB300),
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            isEnglish ? 'Sumo Al-Nublaa' : 'سمو النبلاء',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 46,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 40),
          Container(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Text(
              isEnglish
                  ? 'A company specialized in the implementation and management of construction projects. These projects range from residential, commercial, and industrial buildings to infrastructure such as roads and bridges. We undertake a wide range of tasks including planning, design, engineering, project management, construction, and maintenance.'
                  : 'هي شركة متخصصة في تنفيذ وإدارة مشاريع البناء والتشييد. تتنوع هذه المشاريع بين المباني السكنية، والتجارية، والصناعية، والبنية التحتية مثل الطرق والجسور. تتولى مجموعة واسعة من المهام تشمل التخطيط، والتصميم، والهندسة، وإدارة المشروع، والتشييد، والصيانة.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 19,
                height: 2,
              ),
            ),
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 50,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _AnimatedStatItem(
                number: isEnglish ? '15+' : '١٥+',
                label: isEnglish ? 'Years Experience' : 'سنوات خبرة',
                delay: 0,
              ),
              _AnimatedStatItem(
                number: isEnglish ? '50+' : '٥٠+',
                label: isEnglish ? 'Projects Done' : 'مشروع منجز',
                delay: 100,
              ),
              _AnimatedStatItem(
                number: isEnglish ? '100+' : '١٠٠+',
                label: isEnglish ? 'Happy Clients' : 'عميل راضي',
                delay: 200,
              ),
              _AnimatedStatItem(
                number: isEnglish ? '200+' : '٢٠٠+',
                label: isEnglish ? 'Employees' : 'موظف متخصص',
                delay: 300,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnimatedStatItem extends StatefulWidget {
  final String number;
  final String label;
  final int delay;

  const _AnimatedStatItem({
    required this.number,
    required this.label,
    required this.delay,
  });

  @override
  State<_AnimatedStatItem> createState() => _AnimatedStatItemState();
}

class _AnimatedStatItemState extends State<_AnimatedStatItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _isHovered ? const Color(0xFF1A1F2E) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                _isHovered
                    ? const Color(0xFFFFB300).withOpacity(0.3)
                    : Colors.transparent,
          ),
        ),
        transform:
            _isHovered
                ? Matrix4.translationValues(0, -5, 0)
                : Matrix4.identity(),
        child: Column(
          children: [
            Text(
              widget.number,
              style: TextStyle(
                color: _isHovered ? const Color(0xFFFFB300) : Colors.white,
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.label,
              style: TextStyle(color: Colors.grey[500], fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

// Goals Section
class GoalsSection extends StatelessWidget {
  final bool isEnglish;
  const GoalsSection({super.key, this.isEnglish = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: const Color(0xFF0A0E1A),
      child: Column(
        children: [
          Text(
            isEnglish ? 'Our Goals' : 'أهداف الشركة',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 70),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              _GoalCard(
                icon: Icons.handshake,
                title:
                    isEnglish
                        ? 'Building Strong Relationships'
                        : 'بناء علاقات قوية',
                desc:
                    isEnglish
                        ? 'Building strong relationships with clients and suppliers'
                        : 'بناء علاقات قوية مع العملاء والموردين',
                color: const Color(0xFF4FC3F7),
              ),
              _GoalCard(
                icon: Icons.lightbulb,
                title:
                    isEnglish
                        ? 'Innovation & Development'
                        : 'الابتكار والتطوير',
                desc:
                    isEnglish
                        ? 'Continuous innovation and development in all areas'
                        : 'الابتكار والتطوير المستمر في جميع المجالات',
                color: const Color(0xFFFFB300),
              ),
              _GoalCard(
                icon: Icons.verified,
                title:
                    isEnglish ? 'High Quality Services' : 'خدمات عالية الجودة',
                desc:
                    isEnglish
                        ? 'Providing high quality services that exceed expectations'
                        : 'تقديم خدمات عالية الجودة تفوق التوقعات',
                color: const Color(0xFF81C784),
              ),
              _GoalCard(
                icon: Icons.people,
                title:
                    isEnglish ? 'Community Development' : 'التنمية المجتمعية',
                desc:
                    isEnglish
                        ? 'Contributing to community development'
                        : 'المساهمة في التنمية المجتمعية',
                color: const Color(0xFFBA68C8),
              ),
              _GoalCard(
                icon: Icons.schedule,
                title: isEnglish ? 'Meeting Deadlines' : 'الالتزام بالمواعيد',
                desc:
                    isEnglish
                        ? 'Commitment to project completion deadlines'
                        : 'الالتزام بالمواعيد الزمنية لإنجاز المشاريع',
                color: const Color(0xFFE57373),
              ),
              _GoalCard(
                icon: Icons.trending_up,
                title: isEnglish ? 'Growth & Expansion' : 'النمو والتوسع',
                desc:
                    isEnglish
                        ? 'Seeking market expansion and increasing market share'
                        : 'السعي للتوسع في السوق وزيادة الحصة السوقية',
                color: const Color(0xFF4DD0E1),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GoalCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String desc;
  final Color color;

  const _GoalCard({
    required this.icon,
    required this.title,
    required this.desc,
    required this.color,
  });

  @override
  State<_GoalCard> createState() => _GoalCardState();
}

class _GoalCardState extends State<_GoalCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 320,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: _isHovered ? const Color(0xFF151B2B) : const Color(0xFF0D1117),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color:
                _isHovered
                    ? widget.color.withOpacity(0.5)
                    : const Color(0xFF1E2432),
            width: 2,
          ),
          boxShadow:
              _isHovered
                  ? [
                    BoxShadow(
                      color: widget.color.withOpacity(0.2),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                  ]
                  : null,
        ),
        transform:
            _isHovered
                ? Matrix4.translationValues(0, -8, 0)
                : Matrix4.identity(),
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: widget.color.withOpacity(_isHovered ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(40),
                boxShadow:
                    _isHovered
                        ? [
                          BoxShadow(
                            color: widget.color.withOpacity(0.3),
                            blurRadius: 20,
                          ),
                        ]
                        : null,
              ),
              child: Icon(widget.icon, color: widget.color, size: 40),
            ),
            const SizedBox(height: 24),
            Text(
              widget.title,
              style: TextStyle(
                color: _isHovered ? widget.color : Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.desc,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Services Section
class ServicesSection extends StatelessWidget {
  final bool isEnglish;
  const ServicesSection({super.key, this.isEnglish = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: const Color(0xFF0D1117),
      child: Column(
        children: [
          Text(
            isEnglish ? 'Our Services' : 'خدماتنا',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 70),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              _ServiceCard(
                icon: Icons.home_work,
                title: isEnglish ? 'Residential Buildings' : 'المباني السكنية',
                desc:
                    isEnglish
                        ? 'Building and developing modern residential complexes'
                        : 'بناء وتطوير المجمعات السكنية الحديثة',
              ),
              _ServiceCard(
                icon: Icons.store,
                title: isEnglish ? 'Commercial Buildings' : 'المباني التجارية',
                desc:
                    isEnglish
                        ? 'Construction of commercial centers and exhibitions'
                        : 'إنشاء المراكز التجارية والمعارض',
              ),
              _ServiceCard(
                icon: Icons.factory,
                title: isEnglish ? 'Industrial Buildings' : 'المباني الصناعية',
                desc:
                    isEnglish
                        ? 'Building factories and industrial facilities'
                        : 'بناء المصانع والمنشآت الصناعية',
              ),
              _ServiceCard(
                icon: Icons.route,
                title: isEnglish ? 'Roads & Bridges' : 'الطرق والجسور',
                desc:
                    isEnglish
                        ? 'Implementation of infrastructure projects'
                        : 'تنفيذ مشاريع البنية التحتية',
              ),
              _ServiceCard(
                icon: Icons.architecture,
                title: isEnglish ? 'Engineering Design' : 'التصميم الهندسي',
                desc:
                    isEnglish
                        ? 'Integrated architectural and structural design'
                        : 'تصميم معماري وإنشائي متكامل',
              ),
              _ServiceCard(
                icon: Icons.build,
                title: isEnglish ? 'Maintenance' : 'الصيانة',
                desc:
                    isEnglish
                        ? 'Periodic and emergency maintenance services'
                        : 'خدمات صيانة دورية وطارئة',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String desc;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 300,
        padding: const EdgeInsets.all(36),
        decoration: BoxDecoration(
          gradient:
              _isHovered
                  ? const LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFFFFB300), Color(0xFFFF8F00)],
                  )
                  : const LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFF1A237E), Color(0xFF0D1B3C)],
                  ),
          borderRadius: BorderRadius.circular(24),
          boxShadow:
              _isHovered
                  ? [
                    BoxShadow(
                      color: const Color(0xFFFFB300).withOpacity(0.4),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                  ]
                  : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
        ),
        transform:
            _isHovered
                ? Matrix4.translationValues(0, -10, 0)
                : Matrix4.identity(),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color:
                    _isHovered
                        ? const Color(0xFF0A0E1A).withOpacity(0.3)
                        : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Icon(
                widget.icon,
                color:
                    _isHovered
                        ? const Color(0xFF0A0E1A)
                        : const Color(0xFFFFB300),
                size: 40,
              ),
            ),
            const SizedBox(height: 28),
            Text(
              widget.title,
              style: TextStyle(
                color: _isHovered ? const Color(0xFF0A0E1A) : Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.desc,
              textAlign: TextAlign.center,
              style: TextStyle(
                color:
                    _isHovered
                        ? const Color(0xFF0A0E1A).withOpacity(0.8)
                        : Colors.white.withOpacity(0.7),
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Projects Section
class ProjectsSection extends StatelessWidget {
  final bool isEnglish;
  const ProjectsSection({super.key, this.isEnglish = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: const Color(0xFF0A0E1A),
      child: Column(
        children: [
          Text(
            isEnglish ? 'Our Projects' : 'مشاريعنا',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            isEnglish
                ? 'We are proud of completing many distinguished projects'
                : 'نفخر بإنجاز العديد من المشاريع المتميزة',
            style: TextStyle(color: Colors.grey[500], fontSize: 18),
          ),
          const SizedBox(height: 70),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _ProjectCard(
                title: isEnglish ? 'Najaf International Exhibition' : 'معرض النجف الدولي',
                subtitle: isEnglish ? 'Design & Implementation' : 'تصميم وتنفيذ',
                icon: Icons.museum,
                isEnglish: isEnglish,
                images: const [
                  'assets/images/projects/water_complex/photo_1_2025-12-02_11-40-16.jpg',
                  'assets/images/projects/water_complex/photo_2_2025-12-02_11-40-16.jpg',
                ],
              ),
              _ProjectCard(
                title: isEnglish ? 'Al-Yasser Residential Complex' : 'مجمع الياسر السكني',
                subtitle: isEnglish ? 'Model Residential Complex' : 'مجمع سكني نموذجي',
                icon: Icons.apartment,
                isEnglish: isEnglish,
                images: const [
                  'assets/images/projects/water_complex/IMG_5200.JPG',
                  'assets/images/projects/water_complex/IMG_5201.JPG',
                ],
              ),
              _ProjectCard(
                title: isEnglish ? 'Peace Village Complex' : 'مجمع قرية السلام',
                subtitle: isEnglish ? 'Model Residential Complex' : 'مجمع سكني نموذجي',
                icon: Icons.home,
                isEnglish: isEnglish,
                images: const [
                  'assets/images/projects/water_complex/IMG_5202.JPG',
                  'assets/images/projects/water_complex/IMG_5203.JPG',
                ],
              ),
              _ProjectCard(
                title: isEnglish ? 'Al-Alf Dar Complex' : 'مجمع الألف دار',
                subtitle: isEnglish ? 'Integrated Residential Complex' : 'مجمع سكني متكامل',
                icon: Icons.location_city,
                isEnglish: isEnglish,
                images: const [
                  'assets/images/projects/water_complex/IMG_5205.JPG',
                  'assets/images/projects/water_complex/IMG_5206.JPG',
                ],
              ),
              _ProjectCard(
                title: isEnglish ? 'Al-Noor Residential Complex' : 'مجمع النور السكني',
                subtitle: isEnglish ? 'Model Residential Complex' : 'مجمع سكني نموذجي',
                icon: Icons.holiday_village,
                isEnglish: isEnglish,
                images: const [
                  'assets/images/projects/water_complex/photo_3_2025-12-02_11-40-16.jpg',
                  'assets/images/projects/water_complex/photo_4_2025-12-02_11-40-16.jpg',
                ],
              ),
              _ProjectCard(
                title: isEnglish ? 'Al-Mukarama Roads' : 'طرق حي المكرمة',
                subtitle: isEnglish ? 'Infrastructure - Najaf' : 'بنية تحتية - النجف',
                icon: Icons.add_road,
                isEnglish: isEnglish,
                images: const [
                  'assets/images/projects/water_complex/photo_5_2025-12-02_11-40-16.jpg',
                  'assets/images/projects/water_complex/IMG_5194.JPG',
                ],
              ),
              _ProjectCard(
                title: isEnglish ? 'Baghdad Schools' : 'مدارس بغداد',
                subtitle: isEnglish ? 'School Construction' : 'إنشاء مدارس',
                icon: Icons.school,
                isEnglish: isEnglish,
                images: const [
                  'assets/images/projects/water_complex/IMG_5195.JPG',
                  'assets/images/projects/water_complex/IMG_5198.JPG',
                ],
              ),
              _ProjectCard(
                title:
                    isEnglish
                        ? 'Al-Haydaria Water Complex'
                        : 'مجمع ماء الحيدرية',
                subtitle: isEnglish ? 'Capacity 1000m' : 'سعة ١٠٠٠م',
                icon: Icons.water_drop,
                isEnglish: isEnglish,
                images: const [
                  'assets/images/projects/water_complex/IMG_5194.JPG',
                  'assets/images/projects/water_complex/IMG_5195.JPG',
                ],
              ),
              _ProjectCard(
                title: isEnglish ? 'Al-Abeer Water Complex' : 'مجمع ماء العبير',
                subtitle: isEnglish ? 'Water Project' : 'مشروع مائي',
                icon: Icons.waves,
                isEnglish: isEnglish,
                images: const [
                  'assets/images/projects/water_complex/IMG_5198.JPG',
                  'assets/images/projects/water_complex/IMG_5199.JPG',
                ],
              ),
              _ProjectCard(
                title: isEnglish ? 'Al-Rafaha Building' : 'بناية الرفاهة',
                subtitle: isEnglish ? 'Najaf Province' : 'محافظة النجف',
                icon: Icons.business,
                isEnglish: isEnglish,
              ),
              _ProjectCard(
                title: isEnglish ? 'Mardini Investment' : 'استثمار مارديني',
                subtitle: isEnglish ? 'Entertainment Project' : 'مشروع ترفيهي',
                icon: Icons.attractions,
                isEnglish: isEnglish,
              ),
              _ProjectCard(
                title: isEnglish ? 'Armored Vehicles' : 'سيارات مصفحة',
                subtitle: isEnglish ? 'Conversion for Najaf' : 'تحويل للنجف',
                icon: Icons.local_shipping,
                isEnglish: isEnglish,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isEnglish;
  final List<String> images;

  const _ProjectCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isEnglish = false,
    this.images = const [],
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  void _openProjectDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => ProjectDetailPage(
              title: widget.title,
              subtitle: widget.subtitle,
              icon: widget.icon,
              isEnglish: widget.isEnglish,
              images: widget.images,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openProjectDetail(context),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 230,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color:
                _isHovered ? const Color(0xFF151B2B) : const Color(0xFF0D1117),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color:
                  _isHovered
                      ? const Color(0xFFFFB300)
                      : const Color(0xFF1E2432),
              width: _isHovered ? 2 : 1,
            ),
            boxShadow:
                _isHovered
                    ? [
                      BoxShadow(
                        color: const Color(0xFFFFB300).withOpacity(0.15),
                        blurRadius: 25,
                        offset: const Offset(0, 10),
                      ),
                    ]
                    : null,
          ),
          transform:
              _isHovered
                  ? Matrix4.translationValues(0, -5, 0)
                  : Matrix4.identity(),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color:
                      _isHovered
                          ? const Color(0xFFFFB300).withOpacity(0.2)
                          : const Color(0xFF1A237E).withOpacity(0.3),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Icon(
                  widget.icon,
                  color:
                      _isHovered
                          ? const Color(0xFFFFB300)
                          : const Color(0xFF4FC3F7),
                  size: 30,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _isHovered ? const Color(0xFFFFB300) : Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Project Detail Page
class ProjectDetailPage extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isEnglish;
  final List<String> images;

  const ProjectDetailPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isEnglish = false,
    this.images = const [],
  });

  @override
  State<ProjectDetailPage> createState() => _ProjectDetailPageState();
}

class _ProjectDetailPageState extends State<ProjectDetailPage> {
  int _currentImageIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: widget.isEnglish ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0E1A),
        body: CustomScrollView(
          slivers: [
            // App Bar
            SliverAppBar(
              expandedHeight: 300,
              pinned: true,
              backgroundColor: const Color(0xFF0D1117),
              leading: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                onPressed: () => Navigator.pop(context),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF1A237E),
                        Color(0xFF0D1B3C),
                        Color(0xFF0A0E1A),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFB300).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFFB300).withOpacity(0.3),
                                blurRadius: 30,
                              ),
                            ],
                          ),
                          child: Icon(
                            widget.icon,
                            color: const Color(0xFFFFB300),
                            size: 50,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          widget.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFB300).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            widget.subtitle,
                            style: const TextStyle(
                              color: Color(0xFFFFB300),
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Content
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Gallery
                    if (widget.images.isNotEmpty) ...[
                      _buildImageGallery(),
                      const SizedBox(height: 24),
                    ],
                    // Project Overview
                    _buildSection(
                      widget.isEnglish
                          ? 'Project Overview'
                          : 'نظرة عامة على المشروع',
                      widget.isEnglish
                          ? 'This project is one of the distinguished projects implemented by Sumo Al-Nublaa Company for General Contracting. It was completed with the highest quality standards and within the specified time frame.'
                          : 'هذا المشروع هو أحد المشاريع المتميزة التي نفذتها شركة سمو النبلاء للمقاولات العامة. تم إنجازه بأعلى معايير الجودة وضمن الإطار الزمني المحدد.',
                      Icons.description,
                    ),
                    const SizedBox(height: 24),
                    // Project Features
                    _buildSection(
                      widget.isEnglish ? 'Project Features' : 'مميزات المشروع',
                      widget.isEnglish
                          ? '• Modern architectural design\n• High quality building materials\n• Advanced infrastructure\n• Commitment to international standards\n• Professional project management'
                          : '• تصميم معماري حديث\n• مواد بناء عالية الجودة\n• بنية تحتية متطورة\n• التزام بالمعايير الدولية\n• إدارة مشروع احترافية',
                      Icons.star,
                    ),
                    const SizedBox(height: 24),
                    // Project Status
                    _buildStatusCard(widget.isEnglish),
                    const SizedBox(height: 32),
                    // Contact Button
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                        label: Text(
                          widget.isEnglish
                              ? 'Back to Projects'
                              : 'العودة للمشاريع',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFB300),
                          foregroundColor: const Color(0xFF0A0E1A),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageGallery() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1117),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1E2432)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFB300).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.photo_library,
                  color: Color(0xFFFFB300),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                widget.isEnglish ? 'Project Gallery' : 'معرض صور المشروع',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Text(
                '${_currentImageIndex + 1} / ${widget.images.length}',
                style: TextStyle(color: Colors.grey[400], fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Main Image Display
          Container(
            height: 400,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF1E2432)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: widget.images.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentImageIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => _showFullScreenImage(context, index),
                        child: Image.asset(
                          widget.images[index],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: const Color(0xFF151B2B),
                              child: const Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  color: Colors.grey,
                                  size: 60,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  // Navigation Arrows
                  if (widget.images.length > 1) ...[
                    Positioned(
                      left: 10,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: _buildNavButton(
                          icon: Icons.chevron_left,
                          onTap: () {
                            if (_currentImageIndex > 0) {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: _buildNavButton(
                          icon: Icons.chevron_right,
                          onTap: () {
                            if (_currentImageIndex < widget.images.length - 1) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                  // Fullscreen Button
                  Positioned(
                    top: 10,
                    right: 10,
                    child: _buildNavButton(
                      icon: Icons.fullscreen,
                      onTap:
                          () =>
                              _showFullScreenImage(context, _currentImageIndex),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Thumbnail Strip
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.images.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    _pageController.animateToPage(
                      index,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Container(
                    width: 100,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color:
                            _currentImageIndex == index
                                ? const Color(0xFFFFB300)
                                : const Color(0xFF1E2432),
                        width: _currentImageIndex == index ? 2 : 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9),
                      child: Image.asset(
                        widget.images[index],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: const Color(0xFF151B2B),
                            child: const Center(
                              child: Icon(
                                Icons.image_not_supported,
                                color: Colors.grey,
                                size: 24,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }

  void _showFullScreenImage(BuildContext context, int initialIndex) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => _FullScreenGallery(
              images: widget.images,
              initialIndex: initialIndex,
            ),
      ),
    );
  }

  Widget _buildSection(String title, String content, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1117),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1E2432)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFB300).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: const Color(0xFFFFB300), size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 16,
              height: 1.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(bool isEnglish) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFFFB300).withOpacity(0.1),
            const Color(0xFF1A237E).withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFFB300).withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatusItem(
            isEnglish ? 'Status' : 'الحالة',
            isEnglish ? 'Completed' : 'مكتمل',
            Icons.check_circle,
            const Color(0xFF4CAF50),
          ),
          _buildStatusItem(
            isEnglish ? 'Quality' : 'الجودة',
            isEnglish ? 'Premium' : 'ممتازة',
            Icons.verified,
            const Color(0xFFFFB300),
          ),
          _buildStatusItem(
            isEnglish ? 'Client' : 'العميل',
            isEnglish ? 'Satisfied' : 'راضي',
            Icons.sentiment_satisfied_alt,
            const Color(0xFF2196F3),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// Full Screen Gallery
class _FullScreenGallery extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const _FullScreenGallery({required this.images, required this.initialIndex});

  @override
  State<_FullScreenGallery> createState() => _FullScreenGalleryState();
}

class _FullScreenGalleryState extends State<_FullScreenGallery> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${_currentIndex + 1} / ${widget.images.length}',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: widget.images.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return InteractiveViewer(
                minScale: 0.5,
                maxScale: 4.0,
                child: Center(
                  child: Image.asset(
                    widget.images[index],
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFF151B2B),
                        child: const Center(
                          child: Icon(
                            Icons.image_not_supported,
                            color: Colors.grey,
                            size: 80,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
          // Navigation Arrows
          if (widget.images.length > 1) ...[
            Positioned(
              left: 20,
              top: 0,
              bottom: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    if (_currentIndex > 0) {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Icon(
                      Icons.chevron_left,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 20,
              top: 0,
              bottom: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    if (_currentIndex < widget.images.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Icon(
                      Icons.chevron_right,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Stats Section
class StatsSection extends StatelessWidget {
  final bool isEnglish;
  const StatsSection({super.key, this.isEnglish = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF1A237E), Color(0xFF0D1B3C), Color(0xFF0A0E1A)],
        ),
      ),
      child: Column(
        children: [
          Text(
            isEnglish ? 'Planned Projects' : 'المشاريع المخططة',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            isEnglish
                ? 'Completion rate of planned projects'
                : 'نسبة إنجاز المشاريع المخطط لها',
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 70),
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: [
              _ProgressCard(
                title:
                    isEnglish
                        ? 'Residential Complex Investment in Najaf'
                        : 'استثمار مجمع سكني في النجف',
                percentage: 23,
              ),
              _ProgressCard(
                title:
                    isEnglish
                        ? 'Al-Hussam Residential Complex Investment'
                        : 'استثمار مجمع الحسام السكني',
                percentage: 15,
              ),
              _ProgressCard(
                title:
                    isEnglish
                        ? 'Other Investments in Progress'
                        : 'استثمارات أخرى قيد التنفيذ',
                percentage: 35,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatefulWidget {
  final String title;
  final int percentage;

  const _ProgressCard({required this.title, required this.percentage});

  @override
  State<_ProgressCard> createState() => _ProgressCardState();
}

class _ProgressCardState extends State<_ProgressCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 300,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color:
              _isHovered
                  ? Colors.white.withOpacity(0.15)
                  : Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color:
                _isHovered
                    ? const Color(0xFFFFB300).withOpacity(0.5)
                    : Colors.white.withOpacity(0.1),
            width: 2,
          ),
        ),
        transform:
            _isHovered
                ? Matrix4.translationValues(0, -5, 0)
                : Matrix4.identity(),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CircularProgressIndicator(
                    value: widget.percentage / 100,
                    strokeWidth: 12,
                    backgroundColor: Colors.white.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      _isHovered
                          ? const Color(0xFFFFB300)
                          : const Color(0xFF4FC3F7),
                    ),
                  ),
                ),
                Text(
                  '${widget.percentage}%',
                  style: TextStyle(
                    color: _isHovered ? const Color(0xFFFFB300) : Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Contact Section
class ContactSection extends StatelessWidget {
  final bool isEnglish;
  const ContactSection({super.key, this.isEnglish = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: const Color(0xFF0D1117),
      child: Column(
        children: [
          Text(
            isEnglish ? 'Contact Us' : 'تواصل معنا',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            isEnglish
                ? 'We are here to help you with your next project'
                : 'نحن هنا لمساعدتك في مشروعك القادم',
            style: TextStyle(color: Colors.grey[500], fontSize: 18),
          ),
          const SizedBox(height: 60),
          Container(
            constraints: const BoxConstraints(maxWidth: 550),
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: const Color(0xFF0A0E1A),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFF1E2432)),
            ),
            child: Column(
              children: [
                _InputField(
                  hint: isEnglish ? 'Full Name' : 'الاسم الكامل',
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 20),
                _InputField(
                  hint: isEnglish ? 'Email Address' : 'البريد الإلكتروني',
                  icon: Icons.email_outlined,
                ),
                const SizedBox(height: 20),
                _InputField(
                  hint: isEnglish ? 'Phone Number' : 'رقم الهاتف',
                  icon: Icons.phone_outlined,
                ),
                const SizedBox(height: 20),
                _InputField(
                  hint: isEnglish ? 'Your Message' : 'رسالتك',
                  icon: Icons.message_outlined,
                  maxLines: 4,
                ),
                const SizedBox(height: 32),
                _HoverButton(
                  text: isEnglish ? 'Send Message' : 'إرسال الرسالة',
                  isPrimary: true,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InputField extends StatefulWidget {
  final String hint;
  final IconData icon;
  final int maxLines;

  const _InputField({
    required this.hint,
    required this.icon,
    this.maxLines = 1,
  });

  @override
  State<_InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<_InputField> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (focused) => setState(() => _isFocused = focused),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow:
              _isFocused
                  ? [
                    BoxShadow(
                      color: const Color(0xFFFFB300).withOpacity(0.2),
                      blurRadius: 15,
                    ),
                  ]
                  : null,
        ),
        child: TextField(
          maxLines: widget.maxLines,
          textDirection: TextDirection.rtl,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: TextStyle(color: Colors.grey[600]),
            suffixIcon: Icon(
              widget.icon,
              color: _isFocused ? const Color(0xFFFFB300) : Colors.grey[600],
            ),
            filled: true,
            fillColor: const Color(0xFF151B2B),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFF1E2432)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFFFB300), width: 2),
            ),
          ),
        ),
      ),
    );
  }
}

// Footer Section
class FooterSection extends StatelessWidget {
  final bool isEnglish;
  const FooterSection({super.key, this.isEnglish = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 40),
      color: const Color(0xFF060810),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/logo/لوكو القرية copy.png',
                  height: 70,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFB300), Color(0xFFFF8F00)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.apartment,
                        color: Color(0xFF0A0E1A),
                        size: 28,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEnglish ? 'Sumo Al-Nublaa Company' : 'شركة سمو النبلاء',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    isEnglish
                        ? 'For General Contracting Ltd.'
                        : 'للمقاولات العامة المحدودة',
                    style: const TextStyle(
                      color: Color(0xFFFFB300),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 50,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _FooterContact(
                icon: Icons.location_on,
                text: isEnglish ? 'Iraq - Najaf' : 'العراق - النجف الأشرف',
              ),
              _FooterContact(icon: Icons.phone, text: '+964 XXX XXX XXXX'),
              _FooterContact(icon: Icons.email, text: 'info@sumoalnublaa.com'),
            ],
          ),
          const SizedBox(height: 40),
          Container(height: 1, color: Colors.white.withOpacity(0.1)),
          const SizedBox(height: 30),
          Text(
            isEnglish
                ? '© 2024 Sumo Al-Nublaa General Contracting Ltd. All Rights Reserved.'
                : 'جميع الحقوق محفوظة © ٢٠٢٤ شركة سمو النبلاء للمقاولات العامة المحدودة',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600], fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _FooterContact extends StatefulWidget {
  final IconData icon;
  final String text;

  const _FooterContact({required this.icon, required this.text});

  @override
  State<_FooterContact> createState() => _FooterContactState();
}

class _FooterContactState extends State<_FooterContact> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color:
              _isHovered
                  ? const Color(0xFFFFB300).withOpacity(0.1)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.icon,
              color: _isHovered ? const Color(0xFFFFB300) : Colors.grey[500],
              size: 20,
            ),
            const SizedBox(width: 10),
            Text(
              widget.text,
              style: TextStyle(
                color: _isHovered ? const Color(0xFFFFB300) : Colors.grey[400],
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
