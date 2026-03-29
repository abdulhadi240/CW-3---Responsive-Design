// ============================================================
// Group Number  : [Your Group Number]
// Group Members :
//   1. [Your Name] - [Your Roll Number]
// ============================================================
//
// Description:
//   Adaptive Layout Flutter App
//   - Landscape : Permanent navigation panel on the left +
//                 scrollable main content on the right
//   - Portrait  : AppBar with hamburger menu that opens a
//                 Drawer, followed by scrollable main content
// ============================================================

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ---------------------------------------------------------------------------
// Root application widget
// ---------------------------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adaptive Layout',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const AdaptiveLayoutPage(),
    );
  }
}

// ---------------------------------------------------------------------------
// Main page – switches between landscape and portrait layouts
// ---------------------------------------------------------------------------
class AdaptiveLayoutPage extends StatefulWidget {
  const AdaptiveLayoutPage({super.key});

  @override
  State<AdaptiveLayoutPage> createState() => _AdaptiveLayoutPageState();
}

class _AdaptiveLayoutPageState extends State<AdaptiveLayoutPage> {
  // Navigation items shown in the panel / drawer
  final List<String> _navItems = ['Dashboard', 'Messages'];
  int _selectedIndex = 0;

  // ── Shared widgets ────────────────────────────────────────────────────────

  /// Blue header banner with Flutter logo
  Widget _buildHeaderBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      color: Colors.blue,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FlutterLogo(size: 44),
          SizedBox(width: 12),
          Text(
            'Header Content',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// Scrollable list of main items
  Widget _buildItemList() {
    return Expanded(
      child: ListView.builder(
        itemCount: 20,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              'Main Item ${index + 1}',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: const Text('Subtext goes here'),
          );
        },
      ),
    );
  }

  // ── Landscape-specific widgets ────────────────────────────────────────────

  /// Permanent left navigation panel (landscape mode)
  Widget _buildNavPanel() {
    return Container(
      width: 220,
      color: const Color(0xFFEEEEEE),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              'Navigation',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.grey[800],
              ),
            ),
          ),
          const Divider(height: 1, thickness: 1),
          const SizedBox(height: 8),
          ..._navItems.asMap().entries.map((entry) {
            final isSelected = entry.key == _selectedIndex;
            return ListTile(
              title: Text(
                entry.value,
                style: TextStyle(
                  fontSize: 15,
                  color: isSelected ? Colors.blue : Colors.black87,
                ),
              ),
              selected: isSelected,
              onTap: () => setState(() => _selectedIndex = entry.key),
            );
          }),
        ],
      ),
    );
  }

  /// Right-side main content area (landscape mode)
  Widget _buildMainContent() {
    return Expanded(
      child: Column(
        children: [
          _buildHeaderBanner(),
          _buildItemList(),
        ],
      ),
    );
  }

  // ── Portrait-specific widgets ─────────────────────────────────────────────

  /// Slide-in Drawer (portrait mode)
  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
            child: const Text(
              'Menu (ListView)',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Divider(height: 1, thickness: 1),
          const SizedBox(height: 8),
          ..._navItems.asMap().entries.map((entry) {
            return ListTile(
              title: Text(
                entry.value,
                style: const TextStyle(fontSize: 15),
              ),
              onTap: () {
                setState(() => _selectedIndex = entry.key);
                Navigator.of(context).pop(); // close the drawer
              },
            );
          }),
        ],
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    // ── LANDSCAPE LAYOUT ──────────────────────────────────────────────────
    if (isLandscape) {
      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false, // no hamburger in landscape
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 1,
          title: const Text(
            'Adaptive Layout',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildNavPanel(),    // permanent left panel
            _buildMainContent(), // scrollable right content
          ],
        ),
      );
    }

    // ── PORTRAIT LAYOUT ───────────────────────────────────────────────────
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
        title: const Text(
          'Adaptive Layout',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
      drawer: _buildDrawer(),
      body: Column(
        children: [
          _buildHeaderBanner(),
          _buildItemList(),
        ],
      ),
    );
  }
}
