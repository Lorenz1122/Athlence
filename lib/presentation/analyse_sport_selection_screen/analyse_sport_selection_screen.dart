import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../widgets/app_navigation.dart';
import './widgets/analyse_drag_drop_widget.dart';

class AnalyseSportSelectionScreen extends StatelessWidget {
  const AnalyseSportSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AthlenceScaffold(
      currentIndex: 2,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            // Title
            Text(
              'Sport Advisor',
              style: GoogleFonts.manrope(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Drag a sport into the circle',
              style: GoogleFonts.manrope(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF888888),
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: AnalyseDragDropWidget(
                onSportDropped: (sport) {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          SportEvaluationScreen(sport: sport),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position:
                                    Tween<Offset>(
                                      begin: const Offset(0, 0.1),
                                      end: Offset.zero,
                                    ).animate(
                                      CurvedAnimation(
                                        parent: animation,
                                        curve: Curves.easeOutCubic,
                                      ),
                                    ),
                                child: child,
                              ),
                            );
                          },
                      transitionDuration: const Duration(milliseconds: 350),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Evaluation Screen ───────────────────────────────────────────────────────

class SportEvaluationScreen extends StatelessWidget {
  final SportType sport;

  const SportEvaluationScreen({super.key, required this.sport});

  String get _sportName {
    switch (sport) {
      case SportType.tableTennis:
        return 'Table Tennis';
      case SportType.football:
        return 'Football';
      case SportType.running:
        return 'Running';
    }
  }

  String get _sportEmoji {
    switch (sport) {
      case SportType.tableTennis:
        return '🏓';
      case SportType.football:
        return '⚽';
      case SportType.running:
        return '🏃';
    }
  }

  Color get _sportColor {
    switch (sport) {
      case SportType.tableTennis:
        return const Color(0xFF00FFCC);
      case SportType.football:
        return const Color(0xFF39FF14);
      case SportType.running:
        return const Color(0xFFFF6600);
    }
  }

  String get _analysisTitle {
    switch (sport) {
      case SportType.tableTennis:
        return 'Find your ideal racket type based on your play style';
      case SportType.football:
        return 'Find your best playing position based on your skills';
      case SportType.running:
        return 'Find your ideal running shoes based on your running style';
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _sportColor;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1A),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: color.withAlpha(80),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: color,
                        size: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text(_sportEmoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _sportName,
                        style: GoogleFonts.manrope(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Choose your evaluation',
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          color: const Color(0xFF888888),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Neon divider
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    color.withAlpha(150),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  children: [
                    Expanded(
                      child: _EvaluationCard(
                        icon: Icons.analytics_outlined,
                        title: _analysisTitle,
                        subtitle: 'Sport-specific analysis',
                        color: color,
                        onTap: () => _showQuizSheet(context, 'analysis'),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: _EvaluationCard(
                        icon: Icons.fitness_center_outlined,
                        title: 'Personalized training plan generator',
                        subtitle: 'Training plan',
                        color: color,
                        onTap: () => _showQuizSheet(context, 'training'),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: _EvaluationCard(
                        icon: Icons.restaurant_outlined,
                        title:
                            'Nutrition optimization guide to improve performance',
                        subtitle: 'Nutrition guide',
                        color: color,
                        onTap: () => _showQuizSheet(context, 'nutrition'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showQuizSheet(BuildContext context, String type) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _EvaluationDetailSheet(
        sport: sport,
        type: type,
        color: _sportColor,
        sportName: _sportName,
        sportEmoji: _sportEmoji,
      ),
    );
  }
}

// ─── Evaluation Card ─────────────────────────────────────────────────────────

class _EvaluationCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _EvaluationCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  State<_EvaluationCard> createState() => _EvaluationCardState();
}

class _EvaluationCardState extends State<_EvaluationCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF141414),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: widget.color.withAlpha(60), width: 1),
            boxShadow: [
              BoxShadow(
                color: widget.color.withAlpha(20),
                blurRadius: 16,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: widget.color.withAlpha(25),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: widget.color.withAlpha(80),
                    width: 1,
                  ),
                ),
                child: Icon(widget.icon, color: widget.color, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.subtitle,
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: widget.color,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.title,
                      style: GoogleFonts.manrope(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: widget.color.withAlpha(180),
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Detail Sheet ─────────────────────────────────────────────────────────────

class _EvaluationDetailSheet extends StatelessWidget {
  final SportType sport;
  final String type;
  final Color color;
  final String sportName;
  final String sportEmoji;

  const _EvaluationDetailSheet({
    required this.sport,
    required this.type,
    required this.color,
    required this.sportName,
    required this.sportEmoji,
  });

  String get _title {
    switch (type) {
      case 'analysis':
        switch (sport) {
          case SportType.tableTennis:
            return 'Racket Type Finder';
          case SportType.football:
            return 'Position Finder';
          case SportType.running:
            return 'Running Shoe Finder';
        }
      case 'training':
        return 'Training Plan Generator';
      case 'nutrition':
        return 'Nutrition Optimization Guide';
      default:
        return 'Evaluation';
    }
  }

  List<_QuizQuestion> get _questions {
    if (type == 'analysis') {
      switch (sport) {
        case SportType.tableTennis:
          return [
            _QuizQuestion('What is your primary play style?', [
              'Aggressive looper (topspin attacker)',
              'Defensive chopper',
              'All-round controller',
              'Serve & block counter-attacker',
            ]),
            _QuizQuestion('Which blade characteristic matters most to you?', [
              'Maximum speed (carbon/fiber layers)',
              'Maximum control (pure all-wood)',
              'Balanced speed & feel (5-ply wood)',
              'Vibration dampening (soft composite)',
            ]),
            _QuizQuestion('Your current skill level?', [
              'Beginner (< 1 year)',
              'Intermediate (1–3 years)',
              'Advanced (3–7 years)',
              'Expert / Competitive',
            ]),
          ];
        case SportType.football:
          return [
            _QuizQuestion('Your strongest physical attribute?', [
              'Explosive speed & acceleration',
              'Physical strength & aerial ability',
              'Technical skill & ball control',
              'Tactical vision & passing range',
            ]),
            _QuizQuestion('Preferred area of the pitch?', [
              'Final third (attacking)',
              'Wide channels (flanks)',
              'Central midfield',
              'Defensive third',
            ]),
            _QuizQuestion('Your skill level?', [
              'Recreational / Amateur',
              'Club level',
              'Semi-professional',
              'Professional',
            ]),
          ];
        case SportType.running:
          return [
            _QuizQuestion('How does your foot strike the ground?', [
              'Heel first (heel striker)',
              'Middle of foot (midfoot striker)',
              'Ball of foot (forefoot striker)',
              'Not sure',
            ]),
            _QuizQuestion('What is your primary running terrain?', [
              'Road / Pavement',
              'Trail / Off-road',
              'Track (oval)',
              'Mixed terrain',
            ]),
            _QuizQuestion('Weekly running distance?', [
              'Under 20 km (casual)',
              '20–50 km (regular)',
              '50–80 km (high volume)',
              'Over 80 km (elite)',
            ]),
          ];
      }
    } else if (type == 'training') {
      switch (sport) {
        case SportType.tableTennis:
          return [
            _QuizQuestion('How many sessions per week can you train?', [
              '1–2 sessions',
              '3–4 sessions',
              '5–6 sessions',
              'Daily (7+)',
            ]),
            _QuizQuestion('What is your biggest weakness?', [
              'Footwork & movement',
              'Serve & return',
              'Consistency in rallies',
              'Mental focus under pressure',
            ]),
            _QuizQuestion('Your current fitness level?', [
              'Beginner',
              'Intermediate',
              'Advanced',
            ]),
          ];
        case SportType.football:
          return [
            _QuizQuestion('How many sessions per week can you train?', [
              '1–2 sessions',
              '3–4 sessions',
              '5–6 sessions',
              'Daily',
            ]),
            _QuizQuestion('What aspect needs most improvement?', [
              'Speed & agility',
              'Strength & endurance',
              'Technical ball skills',
              'Tactical positioning',
            ]),
            _QuizQuestion('Your current fitness level?', [
              'Beginner',
              'Intermediate',
              'Advanced',
            ]),
          ];
        case SportType.running:
          return [
            _QuizQuestion('How many runs per week can you manage?', [
              '2–3 runs',
              '4–5 runs',
              '6 runs',
              'Daily',
            ]),
            _QuizQuestion('What is your main training goal?', [
              'Complete a 5K / 10K',
              'Run a half marathon',
              'Run a full marathon',
              'Improve speed / PB',
            ]),
            _QuizQuestion('Your current fitness level?', [
              'Beginner',
              'Intermediate',
              'Advanced',
            ]),
          ];
      }
    } else {
      // nutrition
      switch (sport) {
        case SportType.tableTennis:
          return [
            _QuizQuestion('What is your primary performance goal?', [
              'Improve reaction speed & focus',
              'Build explosive power',
              'Increase endurance for long matches',
              'Faster recovery between sessions',
            ]),
            _QuizQuestion('Dietary preference?', [
              'Omnivore (all foods)',
              'Vegetarian',
              'Vegan',
              'Pescatarian',
            ]),
            _QuizQuestion('How many meals do you eat per day?', [
              '2–3 meals',
              '4–5 meals',
              '6+ meals / frequent snacking',
            ]),
          ];
        case SportType.football:
          return [
            _QuizQuestion('What is your primary performance goal?', [
              'Maximize sprint speed & power',
              'Improve 90-minute endurance',
              'Faster muscle recovery',
              'Maintain optimal body composition',
            ]),
            _QuizQuestion('Dietary preference?', [
              'Omnivore (all foods)',
              'Vegetarian',
              'Vegan',
              'Pescatarian',
            ]),
            _QuizQuestion('How many meals do you eat per day?', [
              '2–3 meals',
              '4–5 meals',
              '6+ meals / frequent snacking',
            ]),
          ];
        case SportType.running:
          return [
            _QuizQuestion('What is your primary performance goal?', [
              'Improve race pace & speed',
              'Build long-distance endurance',
              'Faster post-run recovery',
              'Reduce injury risk',
            ]),
            _QuizQuestion('Dietary preference?', [
              'Omnivore (all foods)',
              'Vegetarian',
              'Vegan',
              'Pescatarian',
            ]),
            _QuizQuestion('How many meals do you eat per day?', [
              '2–3 meals',
              '4–5 meals',
              '6+ meals / frequent snacking',
            ]),
          ];
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Color(0xFF111111),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFF333333),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(sportEmoji, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _title,
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Answer a few questions to get your personalized result.',
              style: GoogleFonts.manrope(
                fontSize: 13,
                color: const Color(0xFF888888),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: _QuizFlow(
              questions: _questions,
              color: color,
              sport: sport,
              type: type,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizQuestion {
  final String question;
  final List<String> options;
  const _QuizQuestion(this.question, this.options);
}

class _QuizFlow extends StatefulWidget {
  final List<_QuizQuestion> questions;
  final Color color;
  final SportType sport;
  final String type;

  const _QuizFlow({
    required this.questions,
    required this.color,
    required this.sport,
    required this.type,
  });

  @override
  State<_QuizFlow> createState() => _QuizFlowState();
}

class _QuizFlowState extends State<_QuizFlow> {
  int _currentStep = 0;
  final List<String> _answers = [];
  bool _done = false;

  String _getResult() {
    switch (widget.type) {
      case 'analysis':
        switch (widget.sport) {
          case SportType.tableTennis:
            final style = _answers.isNotEmpty ? _answers[0] : '';
            final blade = _answers.length > 1 ? _answers[1] : '';
            if (style.contains('Aggressive looper')) {
              return '🏓 Blade: Carbon/fiber composite (e.g. Butterfly Timo Boll ALC or Viscaria) — fast, stiff, low vibration for explosive loops.\n\nForehand rubber: Hard tensor rubber (52–55°) like Tenergy 05 or Dignics 09C — maximum topspin & speed.\n\nBackhand rubber: Medium-hard tensor (47–50°) like Tenergy 64 or Rozena — fast flicks with good arc.\n\nKey tip: Carbon blades amplify speed but reduce feel — invest in quality rubbers to maintain control.';
            } else if (style.contains('Defensive chopper')) {
              return '🏓 Blade: All-wood defensive blade (e.g. Butterfly Cheonji or Nittaku Violin) — soft, flexible, excellent touch for chops.\n\nForehand rubber: Long pimple rubber (e.g. Feint Long III or Curl P-1R) — disrupts opponent\'s topspin, unpredictable returns.\n\nBackhand rubber: Anti-spin rubber (e.g. Butterfly Janus) or inverted soft rubber — absorbs spin, consistent placement.\n\nKey tip: Pair long pips with a slow blade to maximize spin reversal and control.';
            } else if (style.contains('All-round')) {
              return '🏓 Blade: 5-ply all-wood (e.g. Stiga Allround Classic or Butterfly Primorac) — balanced speed, control and feel.\n\nForehand rubber: Medium tensor (47–50°) like Butterfly Sriver or Xiom Vega Pro — consistent loops and drives.\n\nBackhand rubber: Soft tensor (42–45°) like Tibhar Evolution MX-S or Donic Bluefire M2 — easy backhand flicks and blocks.\n\nKey tip: All-round setups forgive technical errors — ideal for developing a complete game.';
            }
            return '🏓 Blade: 5-ply wood with carbon outer layer (e.g. Donic Waldner Senso Carbon) — fast blocks and counters.\n\nForehand rubber: Medium-hard inverted (47–50°) like Xiom Vega Europe — controlled counters with spin.\n\nBackhand rubber: Short pimple rubber (e.g. Butterfly Speedy P.O.) — fast, flat hits that disrupt rhythm.\n\nKey tip: Short pips excel at blocking and hitting but require precise timing — practice flat strokes consistently.';
          case SportType.football:
            final attr = _answers.isNotEmpty ? _answers[0] : '';
            final area = _answers.length > 1 ? _answers[1] : '';
            if (attr.contains('speed') || attr.contains('Speed')) {
              return '⚽ Primary position: Winger (LW / RW) or Striker (ST)\n\nKey strengths to develop:\n• Acceleration over 5–10m (sprint drills)\n• 1v1 dribbling at pace (cone circuits)\n• Finishing under pressure (shooting drills)\n\nRole model: Kylian Mbappé (PSG/France) — explosive pace, direct running, clinical finishing.\n\nTactical tip: Position yourself in behind the defensive line to exploit through-balls and use your speed advantage.';
            } else if (attr.contains('vision') || attr.contains('Vision')) {
              return '⚽ Primary position: Central Midfielder (CM) or Attacking Midfielder (CAM)\n\nKey strengths to develop:\n• Short & long passing accuracy (rondo drills)\n• Spatial awareness & positioning\n• Press resistance (receiving under pressure)\n\nRole model: Kevin De Bruyne (Man City/Belgium) — elite vision, precise through-balls, box-to-box engine.\n\nTactical tip: Constantly scan your surroundings before receiving the ball — this gives you 0.5–1 second advantage over opponents.';
            } else if (attr.contains('Technical')) {
              return '⚽ Primary position: Attacking Midfielder (CAM), Second Striker (SS) or False 9\n\nKey strengths to develop:\n• Close control & dribbling (ball mastery drills)\n• Quick combination play (1-2 passes)\n• Creative decision-making in tight spaces\n\nRole model: Lionel Messi — unmatched close control, dribbling, and creative play in tight spaces.\n\nTactical tip: Drop deep to receive the ball, turn quickly, and drive at defenders — your technical quality creates space for teammates.';
            }
            return '⚽ Primary position: Center-Back (CB) or Defensive Midfielder (CDM)\n\nKey strengths to develop:\n• Aerial duels & heading (crossing drills)\n• Tackling & positioning (defensive shape)\n• Distribution from deep (short & long passes)\n\nRole model: Virgil van Dijk (Liverpool) — dominant in the air, strong in duels, composed on the ball.\n\nTactical tip: Read the game early — anticipate passes rather than reacting, and communicate constantly with your defensive line.';
          case SportType.running:
            final strike = _answers.isNotEmpty ? _answers[0] : '';
            final terrain = _answers.length > 1 ? _answers[1] : '';
            if (strike.contains('Heel')) {
              if (terrain.contains('Road')) {
                return '👟 Recommended shoe: High-cushion road trainer\n\nTop picks:\n• Brooks Ghost 16 — plush heel cushioning, smooth transitions\n• ASICS Gel-Nimbus 26 — maximum gel cushioning for heel strikers\n• New Balance Fresh Foam 1080v13 — ultra-soft midsole\n\nKey features to look for:\n• 10–12mm heel-to-toe drop\n• Thick heel stack (35–40mm)\n• Wide heel base for stability\n\nTip: Heel striking increases impact forces — consider gait retraining exercises to gradually shift toward midfoot.';
              }
              return '👟 Recommended shoe: Cushioned trail shoe\n\nTop picks:\n• Hoka Speedgoat 5 — maximal cushioning for rough terrain\n• Brooks Cascadia 17 — protective heel with trail grip\n\nKey features: High heel stack, rock plate, aggressive outsole lugs.\n\nTip: On trails, heel striking is riskier on uneven ground — focus on shorter strides and higher cadence.';
            } else if (strike.contains('Midfoot')) {
              return '👟 Recommended shoe: Neutral cushioned trainer\n\nTop picks:\n• Nike Pegasus 41 — versatile, responsive for midfoot strikers\n• Saucony Ride 17 — balanced cushioning & energy return\n• On Cloudmonster — cloud cushioning with natural midfoot feel\n\nKey features to look for:\n• 6–8mm heel-to-toe drop\n• Responsive foam midsole (PEBA or EVA)\n• Flexible forefoot for natural toe-off\n\nTip: Midfoot striking is biomechanically efficient — maintain a cadence of 170–180 steps/min for optimal performance.';
            } else if (strike.contains('Forefoot')) {
              return '👟 Recommended shoe: Low-drop performance trainer\n\nTop picks:\n• Altra Escalante 4 — zero-drop, wide toe box, natural feel\n• New Balance FuelCell Rebel v4 — low drop, springy for forefoot runners\n• Saucony Kinvara 15 — lightweight, 4mm drop, responsive\n\nKey features to look for:\n• 0–4mm heel-to-toe drop\n• Flexible, lightweight upper\n• Forefoot cushioning & toe spring\n\nTip: Forefoot striking reduces heel impact but increases calf/Achilles load — build mileage gradually to avoid injury.';
            }
            return '👟 Recommended shoe: Neutral all-rounder\n\nTop picks:\n• ASICS Gel-Kayano 31 — stability & cushioning for all strike patterns\n• Brooks Adrenaline GTS 24 — guided support, versatile\n\nTip: Visit a specialist running store for a gait analysis to determine your exact strike pattern and pronation type.';
        }
      case 'training':
        switch (widget.sport) {
          case SportType.tableTennis:
            final freq = _answers.isNotEmpty ? _answers[0] : '3–4 sessions';
            final weakness = _answers.length > 1 ? _answers[1] : 'Consistency';
            return '🏓 Table Tennis Training Plan\n\nFrequency: $freq per week\n\nWeek 1–4 (Foundation):\n• 20 min multiball drills (forehand/backhand loops)\n• 15 min footwork ladder & shadow play\n• 25 min match practice\n\nWeek 5–8 (Development):\n• Serve & receive drills (10 min)\n• ${weakness.contains('Footwork')
                ? "Falkenberg footwork pattern (20 min)"
                : weakness.contains('Serve')
                ? "Pendulum & reverse pendulum serves (20 min)"
                : "Consistency rallies — 50+ ball exchanges (20 min)"}\n• Tactical match play (30 min)\n\nKey exercises:\n• Butterfly footwork drill\n• Loop-to-loop consistency (forehand)\n• Backhand flick training\n\nRecovery: 1 full rest day between sessions. Stretch wrists, shoulders & hips daily.';
          case SportType.football:
            final freq = _answers.isNotEmpty ? _answers[0] : '3–4 sessions';
            final focus = _answers.length > 1
                ? _answers[1]
                : 'Technical ball skills';
            return '⚽ Football Training Plan\n\nFrequency: $freq per week\n\nWeek 1–4 (Base fitness):\n• 20 min warm-up (dynamic stretching, activation)\n• 20 min ${focus.contains('Speed')
                ? "sprint intervals & agility ladders"
                : focus.contains('Strength')
                ? "resistance training (squats, lunges, core)"
                : focus.contains('Technical')
                ? "ball mastery & dribbling circuits"
                : "positional shadow play & tactical drills"}\n• 20 min small-sided games (5v5)\n\nWeek 5–8 (Sport-specific):\n• Position-specific drills (crossing, finishing, pressing)\n• 11v11 or 8v8 match simulation\n• Video analysis of 1 match per week\n\nKey metrics to track:\n• Sprint speed (10m & 30m)\n• Passing accuracy %\n• Distance covered per session\n\nRecovery: Ice baths after intense sessions, foam roll daily.';
          case SportType.running:
            final freq = _answers.isNotEmpty ? _answers[0] : '4–5 runs';
            final goal = _answers.length > 1 ? _answers[1] : 'Improve speed';
            return '🏃 Running Training Plan\n\nFrequency: $freq per week\n\n${goal.contains('5K') || goal.contains('10K')
                ? "8-Week 5K/10K Plan:\n• Mon: Easy run 30 min (Zone 2)\n• Wed: Interval training 6×400m @ race pace\n• Fri: Tempo run 20 min\n• Sun: Long run 45–60 min\n\nProgression: Add 10% weekly volume max."
                : goal.contains('half')
                ? "12-Week Half Marathon Plan:\n• 2× easy runs (Zone 2, 45–60 min)\n• 1× tempo run (20–30 min @ threshold)\n• 1× long run (build to 18–20 km)\n• 1× rest or cross-training\n\nKey workout: Cruise intervals (3×2km @ HM pace)"
                : goal.contains('marathon')
                ? "16-Week Marathon Plan:\n• 3× easy/medium runs\n• 1× marathon-pace run (10–15 km)\n• 1× long run (build to 32–35 km)\n• 1× rest day\n\nFueling: Practice race nutrition on all long runs."
                : "Speed Development Plan:\n• 2× interval sessions (400m, 800m repeats)\n• 1× tempo run (20–30 min)\n• 1× easy recovery run\n• 1× strides (8×100m after easy run)"}\n\nRecovery: Sleep 8h, foam roll calves & IT band, monthly massage.';
        }
      case 'nutrition':
        switch (widget.sport) {
          case SportType.tableTennis:
            final goal = _answers.isNotEmpty ? _answers[0] : 'Performance';
            final diet = _answers.length > 1 ? _answers[1] : 'Omnivore';
            return '🥗 Table Tennis Nutrition Guide\n\nGoal: $goal\n\nMacro targets:\n• Protein: 1.6–2.0g / kg bodyweight\n• Carbs: 4–6g / kg (fuel for fast-twitch reactions)\n• Fat: 1.0–1.2g / kg (brain & joint health)\n\nPre-match meal (2–3h before):\n• ${diet.contains('Vegan')
                ? "Oats with banana, almond butter & chia seeds"
                : diet.contains('Vegetarian')
                ? "Greek yogurt with berries, granola & honey"
                : "Chicken rice bowl with vegetables & olive oil"}\n\nDuring long matches:\n• Banana or energy gel every 45–60 min\n• 500–750ml water per hour\n\nPost-match recovery:\n• ${diet.contains('Vegan') ? "Protein smoothie: pea protein, oat milk, berries" : "Whey protein shake + fast carbs (banana/rice cakes)"}\n\nKey supplements:\n• Omega-3 (brain & reaction speed)\n• Magnesium (muscle function & sleep)\n• Vitamin D3 (immune & bone health)';
          case SportType.football:
            final goal = _answers.isNotEmpty ? _answers[0] : 'Performance';
            final diet = _answers.length > 1 ? _answers[1] : 'Omnivore';
            return '⚽ Football Nutrition Guide\n\nGoal: $goal\n\nMacro targets:\n• Protein: 1.8–2.2g / kg bodyweight\n• Carbs: 6–8g / kg on match days (glycogen loading)\n• Fat: 1.0–1.5g / kg\n\nMatch day nutrition:\n• Breakfast (4h before): ${diet.contains('Vegan') ? "Oat porridge, banana, peanut butter toast" : "Pasta with tomato sauce, chicken breast, salad"}\n• Pre-match snack (1h before): Banana + energy gel\n• Half-time: Sports drink + energy chews\n• Post-match (within 30 min): ${diet.contains('Vegan') ? "Soy protein shake + white rice" : "Chocolate milk or whey shake + white rice"}\n\nTraining day nutrition:\n• Carb-load before intense sessions\n• Protein spread across 4–5 meals\n• Hydration: 2.5–3L water daily\n\nKey supplements:\n• Creatine monohydrate (5g/day — power & sprint recovery)\n• Beta-alanine (endurance buffer)\n• Iron (especially for high-volume players)';
          case SportType.running:
            final goal = _answers.isNotEmpty ? _answers[0] : 'Endurance';
            final diet = _answers.length > 1 ? _answers[1] : 'Omnivore';
            return '🏃 Runner\'s Nutrition Guide\n\nGoal: $goal\n\nMacro targets:\n• Protein: 1.6–1.8g / kg bodyweight\n• Carbs: 5–10g / kg (scales with weekly mileage)\n• Fat: 1.0–1.5g / kg\n\nPre-run fueling:\n• Short runs (< 60 min): Fasted or light snack (banana)\n• Long runs (> 90 min): ${diet.contains('Vegan') ? "Oats with maple syrup & berries (2–3h before)" : "Bagel with peanut butter & honey (2h before)"}\n\nDuring long runs (> 75 min):\n• 30–60g carbs per hour (gels, chews, dates)\n• 500–750ml fluid per hour\n• Electrolytes (sodium 300–600mg/h) to prevent cramping\n\nPost-run recovery (within 30 min):\n• ${diet.contains('Vegan') ? "Pea protein smoothie + banana + oat milk" : "Chocolate milk (ideal 3:1 carb:protein ratio)"}\n\nKey supplements:\n• Iron (especially female runners — monitor ferritin)\n• Vitamin C (immune support & iron absorption)\n• Magnesium glycinate (muscle recovery & sleep quality)';
        }
      default:
        return 'Your personalized result is ready!';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_done) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: widget.color.withAlpha(20),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: widget.color.withAlpha(80), width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your Result',
                    style: GoogleFonts.manrope(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: widget.color,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _getResult(),
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      color: Colors.white,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                setState(() {
                  _currentStep = 0;
                  _answers.clear();
                  _done = false;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: widget.color.withAlpha(30),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: widget.color, width: 1.5),
                ),
                child: Text(
                  'Start Over',
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: widget.color,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final q = widget.questions[_currentStep];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress
          Row(
            children: List.generate(widget.questions.length, (i) {
              return Expanded(
                child: Container(
                  height: 3,
                  margin: EdgeInsets.only(
                    right: i < widget.questions.length - 1 ? 4 : 0,
                  ),
                  decoration: BoxDecoration(
                    color: i <= _currentStep
                        ? widget.color
                        : const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          Text(
            'Question ${_currentStep + 1} of ${widget.questions.length}',
            style: GoogleFonts.manrope(
              fontSize: 11,
              color: widget.color,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            q.question,
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          ...q.options.map(
            (option) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: () {
                  _answers.add(option);
                  if (_currentStep < widget.questions.length - 1) {
                    setState(() => _currentStep++);
                  } else {
                    setState(() => _done = true);
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: widget.color.withAlpha(50),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    option,
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
