import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() {
  runApp(const HamsterKombatApp());
}

class HamsterKombatApp extends StatelessWidget {
  const HamsterKombatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1C1F24),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentEnergy = 6500;
  int maxEnergy = 6500;
  int coinBalance = 507981;
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) {
    setState(() {
      _scale = 0.95;
      coinBalance += 12;
    });
  }

  void _onTapUp(TapUpDetails details) {
    setState(() {
      _scale = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const TopSection()
                .animate()
                .fade(duration: 500.ms)
                .slideY(begin: -0.2, end: 0, curve: Curves.easeOutQuad),

            const Spacer(),
            GestureDetector(
              onTapDown: _onTapDown,
              onTapUp: _onTapUp,
              onTapCancel: () => setState(() => _scale = 1.0),
              child: AnimatedScale(
                scale: _scale,
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeInOut,
                child: MainClickerArea(balance: coinBalance),
              ),
            ),

            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  EnergyIndicator(current: currentEnergy, max: maxEnergy),
                  const Text(
                    "Boost",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ).animate().fade(delay: 600.ms).slideY(begin: 0.2, end: 0),
            const CustomBottomNavBar()
                .animate()
                .fade(delay: 800.ms)
                .slideY(begin: 1, end: 0, curve: Curves.easeOutBack),
          ],
        ),
      ),
    );
  }
}

class TopSection extends StatelessWidget {
  const TopSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2D3035),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Faik Irkham",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF2D3035),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white12),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.currency_bitcoin,
                      color: Colors.orange,
                      size: 16,
                    ),
                    SizedBox(width: 5),
                    Text("Binance", style: TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: const StatCard(
                  title: "Earn per tap",
                  value: "+12",
                  color: Colors.orange,
                ).animate().fade(delay: 200.ms).scale(duration: 400.ms),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: const StatCard(
                  title: "Coins to level up",
                  value: "10 M",
                  color: Colors.blue,
                ).animate().fade(delay: 400.ms).scale(duration: 400.ms),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: const StatCard(
                  title: "Profit per hour",
                  value: "+636.31K",
                  color: Colors.green,
                ).animate().fade(delay: 600.ms).scale(duration: 400.ms),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF272A2F),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.monetization_on, size: 14, color: color),
              const SizedBox(width: 4),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MainClickerArea extends StatelessWidget {
  final int balance;
  const MainClickerArea({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/coin.png', width: 40, height: 40)
                .animate(onPlay: (controller) => controller.repeat())
                .shimmer(
                  duration: 2000.ms,
                  color: Colors.white.withOpacity(0.3),
                )
                .then(delay: 2000.ms),
            const SizedBox(width: 10),
            Text(
              "$balance",
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
          ],
        ).animate().fade().slideY(begin: 0.5, end: 0),
        const SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Epic >",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text("Level 6/10", style: TextStyle(color: Colors.grey[400])),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          height: 12,
          decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade700),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: 0.6,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [Colors.purpleAccent, Colors.blueAccent],
                ),
              ),
            ).animate().shimmer(duration: 1500.ms),
          ),
        ),
        const SizedBox(height: 40),
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF4B5EFC).withOpacity(0.4),
                        blurRadius: 100,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .scale(
                  begin: const Offset(1, 1),
                  end: const Offset(1.1, 1.1),
                  duration: 2000.ms,
                ),
            Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF252A40),
                border: Border.all(color: const Color(0xFF394268), width: 8),
              ),
            ),
            Image.asset('assets/hamster_main.png', height: 220)
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .moveY(
                  begin: 0,
                  end: -10,
                  duration: 2000.ms,
                  curve: Curves.easeInOut,
                ), // Naik turun perlahan
          ],
        ).animate().scale(
          duration: 800.ms,
          curve: Curves.elasticOut,
          begin: const Offset(0, 0),
          end: const Offset(1, 1),
        ),
      ],
    );
  }
}

class EnergyIndicator extends StatelessWidget {
  final int current;
  final int max;

  const EnergyIndicator({super.key, required this.current, required this.max});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.flash_on, color: Colors.orange, size: 20)
            .animate(onPlay: (c) => c.repeat())
            .tint(color: Colors.yellow, duration: 500.ms)
            .then(delay: 500.ms)
            .tint(color: Colors.orange),
        const SizedBox(width: 4),
        Text(
          "$current / $max",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF272A2F),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          NavItem(
            icon: Icons.currency_exchange,
            label: "Exchange",
            isSelected: true,
          ),
          NavItem(icon: Icons.api, label: "Mine", isSelected: false),
          NavItem(icon: Icons.people, label: "Friends", isSelected: false),
          NavItem(
            icon: Icons.monetization_on,
            label: "Earn",
            isSelected: false,
          ),
          NavItem(icon: Icons.token, label: "Airdrop", isSelected: false),
        ],
      ),
    );
  }
}

class NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;

  const NavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isSelected ? Colors.white : Colors.grey, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}
