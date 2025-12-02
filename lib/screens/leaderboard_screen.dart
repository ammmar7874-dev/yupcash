import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A2E), // Dark background matching the image
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Gradient Header
              _buildHeader(),
              const SizedBox(height: 20),
              // Top 3 Podium
              _buildTopThreePodium(),
              const SizedBox(height: 24),
              // Ranked List
              _buildRankedList(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, bottom: 30, left: 16, right: 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF9D00FF),
            Color(0xFFFF512F),
          ], // Purple to Orange gradient
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.emoji_events_outlined, // Crown icon placeholder
            color: Colors.white,
            size: 48,
          ),
          const SizedBox(height: 12),
          const Text(
            'Leaderboard',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Top earners this week',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopThreePodium() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2nd Place
          Expanded(
            child: _buildPodiumCard(
              rank: 2,
              name: 'Sarah Smith',
              coins: '12,850',
              color: const Color(0xFF00D9A3), // Green
              imageIndex: 5,
              height: 130,
              avatarSize: 65,
            ),
          ),
          const SizedBox(width: 12),
          // 1st Place
          Expanded(
            child: _buildPodiumCard(
              rank: 1,
              name: 'Alex Johnson',
              coins: '15,420',
              color: const Color(0xFFD946EF), // Pink
              imageIndex: 3,
              height: 160,
              isFirst: true,
              avatarSize: 80,
            ),
          ),
          const SizedBox(width: 12),
          // 3rd Place
          Expanded(
            child: _buildPodiumCard(
              rank: 3,
              name: 'Mike Wilson',
              coins: '11,200',
              color: const Color(0xFFFF6B35), // Orange
              imageIndex: 8,
              height: 130,
              avatarSize: 65,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumCard({
    required int rank,
    required String name,
    required String coins,
    required Color color,
    required int imageIndex,
    required double height,
    bool isFirst = false,
    required double avatarSize,
  }) {
    return SizedBox(
      height: height + (avatarSize / 2),
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          // Card Background
          Container(
            height: height,
            width: double.infinity,
            padding: EdgeInsets.only(
              top: (avatarSize / 2) + 4,
              left: 4,
              right: 4,
              bottom: 12,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF252533),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(isFirst ? 24 : 16),
                topRight: Radius.circular(isFirst ? 24 : 16),
                bottomLeft: const Radius.circular(16),
                bottomRight: const Radius.circular(16),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (isFirst) ...[
                  const Icon(
                    Icons.emoji_events_outlined,
                    color: Color(0xFFFFD700),
                    size: 32,
                  ),
                  const SizedBox(height: 4),
                ],
                const Spacer(),
                Text(
                  name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.monetization_on_outlined,
                      color: Color(0xFFFFD700),
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      coins,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          // Avatar and Rank Badge
          Positioned(
            top: 0,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                // Avatar Border
                Container(
                  width: avatarSize,
                  height: avatarSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 3),
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://i.pravatar.cc/150?img=$imageIndex',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Rank Badge
                Positioned(
                  bottom: -12,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF252533),
                        width: 3,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '$rank',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRankedList() {
    final users = [
      {
        'rank': 4,
        'name': 'Emma Davis',
        'coins': '9,750',
        'color': const Color(0xFFB55BE2),
        'initials': 'ED',
      },
      {
        'rank': 5,
        'name': 'Chris Brown',
        'coins': '8,900',
        'color': const Color(0xFF4A90E2),
        'initials': 'CB',
      },
      {
        'rank': 6,
        'name': 'Lisa Taylor',
        'coins': '7,650',
        'color': const Color(0xFFFF3D96),
        'initials': 'LT',
      },
      {
        'rank': 7,
        'name': 'David Lee',
        'coins': '6,800',
        'color': const Color(0xFF00D9A3),
        'initials': 'DL',
      },
      {
        'rank': 8,
        'name': 'Amy Chen',
        'coins': '5,950',
        'color': const Color(0xFF7B2CBF),
        'initials': 'AC',
      },
      {
        'rank': 9,
        'name': 'Tom Harris',
        'coins': '5,100',
        'color': const Color(0xFFFF6B6B),
        'initials': 'TH',
      },
      {
        'rank': 10,
        'name': 'Julia Martin',
        'coins': '4,500',
        'color': const Color(0xFF00B894),
        'initials': 'JM',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      shrinkWrap: true, // Important for nested scrolling
      physics:
          const NeverScrollableScrollPhysics(), // Disable internal scrolling
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF252533), // Dark card background
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              // Rank Box
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E), // Darker inner box
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    '${user['rank']}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Avatar (Initials)
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: user['color'] as Color,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    user['initials'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Name
              Expanded(
                child: Text(
                  user['name'] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              // Coins
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E), // Darker pill background
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.monetization_on_outlined,
                      color: Color(0xFFFFD700),
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      user['coins'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
