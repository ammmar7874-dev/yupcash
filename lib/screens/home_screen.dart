import 'package:flutter/material.dart';
import 'scratch_game_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Section
                  _buildHeader(context, size),
                  const SizedBox(height: 20),

                  // Balance Cards
                  _buildBalanceCards(size),
                  const SizedBox(height: 16),

                  // Action Buttons
                  _buildActionButtons(size),
                  const SizedBox(height: 24),

                  // Earn Fast Section
                  _buildSectionTitle('Earn Fast'),
                  const SizedBox(height: 12),
                  _buildEarnFastCards(size),
                  const SizedBox(height: 16),

                  // Lucky Bonus Ad
                  _buildLuckyBonusAd(size),
                  const SizedBox(height: 24),

                  // Extra Earn Section
                  _buildSectionTitle('Extra Earn'),
                  const SizedBox(height: 12),
                  _buildExtraEarnGrid(context, size),
                  const SizedBox(height: 24),

                  // More Rewards Section
                  _buildSectionTitle('More Rewards'),
                  const SizedBox(height: 12),
                  _buildMoreRewardsCards(size),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Size size) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: Color(0xFF00D9A3),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome',
                  style: TextStyle(color: Colors.white54, fontSize: 10),
                ),
                Text(
                  'Pradeep Kumar',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF3D96), Color(0xFFB55BE2)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'Refer Us',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceCards(Size size) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFB55BE2), // Purple
            Color(0xFFFF3D96), // Pink
            Color(0xFFFF6B35), // Orange
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(255, 255, 255, 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Total Balance',
                      style: TextStyle(color: Colors.white70, fontSize: 10),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '200',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(255, 255, 255, 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.currency_rupee,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Approx Balance',
                      style: TextStyle(color: Colors.white70, fontSize: 10),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '2',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(Size size) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9810FA), Color(0xFF4F39F6)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(255, 255, 255, 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const Text(
                  'Follow & Earn',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.normal,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(width: 2),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00C950), Color(0xFF009966)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(255, 255, 255, 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.card_giftcard,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const Text(
                  'Refer to Earn',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.normal,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(width: 2),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildEarnFastCards(Size size) {
    return Row(
      children: [
        Expanded(
          child: _buildGameCard(
            'Game 1',
            '100',
            'assets/images/g1.png',
            imageBackgroundGradient: const LinearGradient(
              colors: [
                Color(0xFF51A2FF),
                Color(0xFF155DFC),
                Color(0xFF00D3F2),
                Color(0xFF05DF72),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildGameCard('Scratch Card', '100K', 'assets/images/g2.png'),
        ),
      ],
    );
  }

  Widget _buildGameCard(
    String title,
    String reward,
    String imagePath, {
    Gradient? imageBackgroundGradient,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A3E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Image area
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: AspectRatio(
              aspectRatio: 1.0,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(gradient: imageBackgroundGradient),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          ),
          // Bottom section with title and reward
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Text(
                      'Get Upto ',
                      style: TextStyle(color: Colors.white60, fontSize: 10),
                    ),
                    const Text('🪙', style: TextStyle(fontSize: 12)),
                    const SizedBox(width: 4),
                    Text(
                      reward,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLuckyBonusAd(Size size) {
    return Container(
      width: double.infinity,
      height: 90,
      padding: const EdgeInsets.only(left: 16, top: 12, right: 0, bottom: 0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFB946D3), Color(0xFF9D4EDD)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'LUCKY',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.1,
                  ),
                ),
                const Text(
                  'BONUS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(255, 255, 255, 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Ad',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomRight: Radius.circular(16),
            ),
            child: Image.asset(
              'assets/images/bonus.png',
              height: 90,
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExtraEarnGrid(BuildContext context, Size size) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 0.705,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ScratchGameScreen(),
              ),
            );
          },
          child: _buildRewardCard(
            'Scrach',
            '200',
            'assets/images/Home (1).png',
            const LinearGradient(
              colors: [Color(0xFFFFB88C), Color(0xFFFF6B9D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            showBadge: true,
          ),
        ),
        _buildRewardCard(
          'Review & Earn',
          '150',
          'assets/images/Home (3).png',
          const LinearGradient(
            colors: [Color(0xFF6B8CFF), Color(0xFF8B6BFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          showBadge: true,
        ),
        _buildRewardCard(
          'Playtime Game',
          '500',
          'assets/images/Home (3).png',
          const LinearGradient(
            colors: [Color(0xFF00D9A3), Color(0xFF00B894)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          showBadge: true,
        ),
        _buildRewardCard(
          'Pubscale',
          '1K',
          'assets/images/Home (4).png',
          const LinearGradient(
            colors: [Color(0xFF6B8CFF), Color(0xFF8B6BFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          showBadge: false,
        ),
      ],
    );
  }

  Widget _buildRewardCard(
    String title,
    String reward,
    String imagePath,
    Gradient gradient, {
    bool showBadge = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A3E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Image area
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: AspectRatio(
              aspectRatio: 1.0,
              child: Image.asset(
                imagePath,
                fit: BoxFit.fill,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
          // Bottom section with title and reward
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Text(
                      'Get Upto ',
                      style: TextStyle(color: Colors.white60, fontSize: 10),
                    ),
                    Image.asset(
                      'assets/images/coin.png',
                      width: 12,
                      height: 12,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      reward,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoreRewardsCards(Size size) {
    return Column(
      children: [
        _buildMoreRewardCard(
          'IN APP GAME\nMATH QUIZ',
          'assets/images/Frame 29.png',
          const LinearGradient(
            colors: [Color(0xFF6200EA), Color(0xFF9D4EDD)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          overlayImage: 'assets/images/f1.png',
        ),
        const SizedBox(height: 10),
        _buildMoreRewardCard(
          'RATE AND\nEARN',
          'assets/images/Frame 29 (1).png',
          const LinearGradient(
            colors: [Color(0xFF00BFA5), Color(0xFF1DE9B6)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          overlayImage: 'assets/images/f3.png',
        ),
        const SizedBox(height: 10),
        _buildMoreRewardCard(
          'MORE APPS',
          'assets/images/Frame 29 (2).png',
          const LinearGradient(
            colors: [Color(0xFF64DD17), Color(0xFF76FF03)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          overlayImage: 'assets/images/f2.png',
          overlayImageHeight: 60,
        ),
      ],
    );
  }

  Widget _buildMoreRewardCard(
    String title,
    String imagePath,
    Gradient gradient, {
    String? overlayImage,
    double? overlayImageHeight,
  }) {
    return Container(
      width: double.infinity,
      height: 80,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color.fromRGBO(0, 0, 0, 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Title on the left
          Positioned(
            left: 20,
            top: 0,
            bottom: 0,
            child: Center(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          // Image on the right
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image.asset(
                imagePath,
                height: 80,
                fit: BoxFit.contain,
                alignment: Alignment.centerRight,
              ),
            ),
          ),
          // Overlay image on top (f1, f2, or f3)
          if (overlayImage != null)
            Positioned(
              right: 30,
              top: 0,
              bottom: 0,
              child: Center(
                child: SizedBox(
                  height: overlayImageHeight ?? 80,
                  child: Image.asset(
                    overlayImage,
                    height: overlayImageHeight ?? 80,
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
