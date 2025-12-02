import 'package:flutter/material.dart';
import 'package:yupcash/login_screen.dart';

class OnboardingContent {
  final String imageAbove;
  final String imageBelow;
  final String title;
  final String subtitle;

  OnboardingContent({
    required this.imageAbove,
    required this.imageBelow,
    required this.title,
    required this.subtitle,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _pageIndex = 0;

  final List<OnboardingContent> _contents = [
    OnboardingContent(
      imageAbove: 'assets/images/o11.png',
      imageBelow: 'assets/images/o12.png',
      title: 'Earn Coins',
      subtitle: 'Play games, complete tasks,and \nearn coins every day',
    ),
    OnboardingContent(
      imageAbove: 'assets/images/o21.png',
      imageBelow: 'assets/images/o22.png',
      title: 'Play Games',
      subtitle: 'Discover fun games and challenge your \nfriends to win big',
    ),
    OnboardingContent(
      imageAbove: 'assets/images/o31.png',
      imageBelow: 'assets/images/o32.png',
      title: 'Withdraw Fast',
      subtitle: 'Cash out your earnings instantly\nto your preferred wallet',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_pageIndex < _contents.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  void _skip() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // Basic responsiveness calculations
    final double headerIconSize = size.height * 0.07; // 7% of screen height
    final double mainImageHeight = size.height * 0.22; // 22% of screen height
    final double titleFontSize =
        size.width * 0.06; // 6% of screen width (increased)
    final double subtitleFontSize = size.width * 0.032; // 3.2% of screen width

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Skip Button
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 10.0, top: 4.0),
                  child: TextButton(
                    onPressed: _skip,
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Colors.white54, fontSize: 14),
                    ),
                  ),
                ),
              ),

              // Header Icon (Static across pages)
              // PageView for changing content
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _contents.length,
                  onPageChanged: (index) {
                    setState(() {
                      _pageIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        // Image above the text
                        Image.asset(
                          _contents[index].imageAbove,
                          height: mainImageHeight,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 7),
                        Text(
                          _contents[index].title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40.0),
                          child: Text(
                            _contents[index].subtitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: subtitleFontSize,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Image below the text
                        Image.asset(
                          _contents[index].imageBelow,
                          height: mainImageHeight,
                          fit: BoxFit.contain,
                        ),
                        const Spacer(),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),

              // Pagination Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _contents.length,
                  (index) => _buildDot(index: index),
                ),
              ),
              const SizedBox(height: 2),
              // Next Button
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 24.0,
                ),
                child: Container(
                  width: double.infinity,
                  height: 45,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFB55BE2), // Purple
                        Color(0xFFFF3D96), // Pink
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromRGBO(255, 61, 150, 0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _nextPage,
                      borderRadius: BorderRadius.circular(16),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _pageIndex == _contents.length - 1
                                  ? 'Get Started'
                                  : 'Next',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (_pageIndex != _contents.length - 1) ...[
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                                size: 18,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot({required int index}) {
    bool isActive = index == _pageIndex;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 20 : 7,
      height: 7,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFFF3D96) : Colors.white24,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
