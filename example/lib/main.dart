import 'package:flutter/material.dart';
import 'package:flutter_shimmer_easy/flutter_shimmer_easy.dart';

void main() => runApp(const ShimmerDemoApp());

class ShimmerDemoApp extends StatelessWidget {
  const ShimmerDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'flutter_shimmer_easy demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const DemoHome(),
    );
  }
}

class DemoHome extends StatefulWidget {
  const DemoHome({super.key});

  @override
  State<DemoHome> createState() => _DemoHomeState();
}

class _DemoHomeState extends State<DemoHome> {
  bool _isLoading = true;

  void _toggleLoading() => setState(() => _isLoading = !_isLoading);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shimmer Easy Demo')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _toggleLoading,
        icon: Icon(_isLoading ? Icons.done : Icons.refresh),
        label: Text(_isLoading ? 'Show content' : 'Show shimmer'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          const _SectionTitle('1) Basic usage'),
          ShimmerBox(
            config: ShimmerConfig(enabled: _isLoading),
            child: const _SimpleCard(),
          ),
          const SizedBox(height: 20),
          const _SectionTitle('2) Dark preset'),
          Container(
            padding: const EdgeInsets.all(12),
            color: const Color(0xFF181A20),
            child: ShimmerBox(
              config: ShimmerConfig.dark.copyWith(enabled: _isLoading),
              child: const _DarkRow(),
            ),
          ),
          const SizedBox(height: 20),
          const _SectionTitle('3) Custom direction and radius'),
          ShimmerBox(
            config: ShimmerConfig(
              enabled: _isLoading,
              direction: ShimmerDirection.ttb,
              borderRadius: BorderRadius.circular(14),
              baseColor: const Color(0xFFE8EAF6),
              highlightColor: Colors.white,
            ),
            child: Container(
              height: 140,
              decoration: BoxDecoration(
                color: const Color(0xFFE8EAF6),
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const _SectionTitle('4) Disable shimmer using loaded factory'),
          ShimmerBox.loaded(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Text('This always shows real content'),
            ),
          ),
          const SizedBox(height: 20),
          const _SectionTitle('5) List item usage (recommended for listing)'),
          ...List<Widget>.generate(4, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ShimmerBox(
                config: ShimmerConfig(
                  enabled: _isLoading,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _ListItemTile(index: index),
              ),
            );
          }),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: Colors.grey.shade700,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SimpleCard extends StatelessWidget {
  const _SimpleCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade300,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(height: 12, color: Colors.grey.shade300),
                const SizedBox(height: 8),
                FractionallySizedBox(
                  widthFactor: 0.65,
                  child: Container(height: 10, color: Colors.grey.shade200),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkRow extends StatelessWidget {
  const _DarkRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFF2A2A2A),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(height: 12, color: const Color(0xFF2A2A2A)),
              const SizedBox(height: 8),
              FractionallySizedBox(
                widthFactor: 0.5,
                child: Container(height: 10, color: const Color(0xFF2A2A2A)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ListItemTile extends StatelessWidget {
  const _ListItemTile({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(height: 12, color: Colors.grey.shade300),
                const SizedBox(height: 8),
                FractionallySizedBox(
                  widthFactor: 0.7,
                  child: Container(height: 10, color: Colors.grey.shade200),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text('#${index + 1}', style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
