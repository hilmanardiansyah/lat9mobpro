import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Animations Demo',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chapter 9 - Animations Demo')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _NavTile(
            title: '1) Implicit Animations',
            subtitle: 'AnimatedContainer, Opacity, Positioned, Scale, Rotation',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ImplicitDemo()),
            ),
          ),
          _NavTile(
            title: '2) Custom Implicit (TweenAnimationBuilder)',
            subtitle: 'Scale + Color.lerp + radius',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TweenBuilderDemo()),
            ),
          ),
          _NavTile(
            title: '3) Explicit Animations (Controller)',
            subtitle: 'Play/Pause/Reverse + status listener',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExplicitDemo()),
            ),
          ),
          _NavTile(
            title: '4) Hero Animation',
            subtitle: 'List → Detail dengan tag yang sama',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HeroListPage()),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _NavTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class ImplicitDemo extends StatefulWidget {
  const ImplicitDemo({super.key});

  @override
  State<ImplicitDemo> createState() => _ImplicitDemoState();
}

class _ImplicitDemoState extends State<ImplicitDemo> {
  bool expanded = false;
  bool visible = true;
  bool topLeft = true;
  bool rotated = false;
  bool scaled = false;

  @override
  Widget build(BuildContext context) {
    final boxSize = expanded ? 240.0 : 110.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Implicit Animations')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonal(
                  onPressed: () => setState(() => expanded = !expanded),
                  child: const Text('AnimatedContainer'),
                ),
                FilledButton.tonal(
                  onPressed: () => setState(() => visible = !visible),
                  child: const Text('AnimatedOpacity'),
                ),
                FilledButton.tonal(
                  onPressed: () => setState(() => topLeft = !topLeft),
                  child: const Text('AnimatedPositioned'),
                ),
                FilledButton.tonal(
                  onPressed: () => setState(() => scaled = !scaled),
                  child: const Text('AnimatedScale'),
                ),
                FilledButton.tonal(
                  onPressed: () => setState(() => rotated = !rotated),
                  child: const Text('AnimatedRotation'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: RepaintBoundary(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => expanded = !expanded),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 700),
                          curve: Curves.easeInOut,
                          width: boxSize,
                          height: boxSize,
                          decoration: BoxDecoration(
                            color: expanded ? Colors.blue : Colors.red,
                            borderRadius: BorderRadius.circular(
                              expanded ? 48 : 12,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              expanded ? 'Expanded' : 'Tap me',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      AnimatedOpacity(
                        opacity: visible ? 1.0 : 0.1,
                        duration: const Duration(milliseconds: 450),
                        child: const Text('Opacity demo'),
                      ),
                      const SizedBox(height: 16),
                      AnimatedRotation(
                        turns: rotated ? 0.5 : 0.0,
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeInOut,
                        child: AnimatedScale(
                          scale: scaled ? 1.4 : 1.0,
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeOutBack,
                          child: const Icon(Icons.flutter_dash, size: 52),
                        ),
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: 260,
                        height: 140,
                        child: Stack(
                          children: [
                            AnimatedPositioned(
                              duration: const Duration(milliseconds: 350),
                              curve: Curves.easeInOut,
                              top: topLeft ? 10 : 70,
                              left: topLeft ? 10 : 170,
                              child: Container(
                                width: 70,
                                height: 50,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'Move',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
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
}

class TweenBuilderDemo extends StatefulWidget {
  const TweenBuilderDemo({super.key});

  @override
  State<TweenBuilderDemo> createState() => _TweenBuilderDemoState();
}

class _TweenBuilderDemoState extends State<TweenBuilderDemo> {
  double target = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TweenAnimationBuilder Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              onPressed: () =>
                  setState(() => target = target == 0.0 ? 1.0 : 0.0),
              child: const Text('Toggle'),
            ),
            const SizedBox(height: 16),
            TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 800),
              tween: Tween(begin: 0.0, end: target),
              curve: Curves.elasticOut,
              builder: (context, value, child) {
                return Transform.scale(
                  scale: 0.7 + (value * 0.8),
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Color.lerp(Colors.red, Colors.blue, value),
                      borderRadius: BorderRadius.circular(8 + (value * 52)),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ExplicitDemo extends StatefulWidget {
  const ExplicitDemo({super.key});

  @override
  State<ExplicitDemo> createState() => _ExplicitDemoState();
}

class _ExplicitDemoState extends State<ExplicitDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> rotate;
  late final Animation<double> scale;
  String statusText = 'idle';

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    rotate = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));

    scale = Tween<double>(begin: 1.0, end: 1.35).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
      ),
    );

    controller.addStatusListener((s) {
      setState(() => statusText = s.name);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explicit Animations')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text('Status: $statusText'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                FilledButton(
                  onPressed: () => controller.forward(),
                  child: const Text('Play'),
                ),
                FilledButton.tonal(
                  onPressed: () => controller.reverse(),
                  child: const Text('Reverse'),
                ),
                FilledButton.tonal(
                  onPressed: () => controller.stop(),
                  child: const Text('Pause'),
                ),
                FilledButton.tonal(
                  onPressed: () => controller.repeat(),
                  child: const Text('Repeat'),
                ),
                OutlinedButton(
                  onPressed: () => controller.reset(),
                  child: const Text('Reset'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Center(
                child: RepaintBoundary(
                  child: AnimatedBuilder(
                    animation: controller,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: rotate.value * 2 * math.pi,
                        child: Transform.scale(
                          scale: scale.value,
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      width: 120,
                      height: 120,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        'Explicit',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HeroListPage extends StatelessWidget {
  const HeroListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(8, (i) => i);

    return Scaffold(
      appBar: AppBar(title: const Text('Hero List')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: items.length,
        itemBuilder: (context, i) {
          final tag = 'hero-$i';
          return InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => HeroDetailPage(tag: tag, index: i),
              ),
            ),
            child: Card(
              child: Center(
                child: Hero(
                  tag: tag,
                  child: Icon(Icons.image, size: 64 + i.toDouble() * 2),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class HeroDetailPage extends StatelessWidget {
  final String tag;
  final int index;

  const HeroDetailPage({super.key, required this.tag, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hero Detail #$index')),
      body: Center(
        child: Hero(tag: tag, child: const Icon(Icons.image, size: 220)),
      ),
    );
  }
}
