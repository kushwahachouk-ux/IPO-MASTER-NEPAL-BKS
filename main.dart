import 'package:flutter/material.dart';

void main() => runApp(const IpoMasterApp());

class IpoMasterApp extends StatelessWidget {
  const IpoMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IPO MASTER NEPAL BKS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1764CE)),
        scaffoldBackgroundColor: const Color(0xFFF1F5FC),
        useMaterial3: true,
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool nepali = true;
  int tab = 0;

  String tr(String np, String en) => nepali ? np : en;

  @override
  Widget build(BuildContext context) {
    final services = [
      (Icons.add_box_outlined, tr('IPO आवेदन', 'IPO Apply')),
      (Icons.search, tr('IPO नतिजा', 'IPO Result')),
      (Icons.people_outline, tr('खाताहरू', 'Accounts')),
      (Icons.pie_chart_outline, tr('पोर्टफोलियो', 'Portfolio')),
      (Icons.event_busy, tr('म्याद समाप्ति', 'Expiry')),
      (Icons.notifications_none, tr('सूचनाहरू', 'Alerts')),
      (Icons.admin_panel_settings_outlined, 'Admin'),
      (Icons.settings_outlined, tr('सेटिङ', 'Settings')),
      (Icons.info_outline, tr('हाम्रो बारेमा', 'About Us')),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF102B59),
        foregroundColor: Colors.white,
        title: const Text('IPO MASTER NEPAL BKS',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () => setState(() => nepali = !nepali),
            child: Text(nepali ? 'नेपाली' : 'English',
                style: const TextStyle(color: Colors.white)),
          ),
          IconButton(
            onPressed: () => _showInfo(context, tr('सूचनाहरू', 'Notifications'),
                tr('सूचना सुविधा पछि जोडिनेछ।', 'Notifications will be connected later.')),
            icon: const Icon(Icons.notifications_none),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF102B59),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tr('नमस्कार! 🙏', 'Welcome!'),
                    style: const TextStyle(color: Colors.white, fontSize: 23,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(tr('नेपाल IPO ड्यासबोर्ड', 'Your Nepal IPO Dashboard'),
                    style: const TextStyle(color: Color(0xFFD5E5FF))),
                const SizedBox(height: 16),
                Row(children: [
                  _summaryCard(tr('कुल लगानी', 'Total Investment'), 'Rs. 0.00'),
                  const SizedBox(width: 10),
                  _summaryCard(tr('कुल नाफा', 'Total Profit'), 'Rs. 0.00'),
                ])
              ],
            ),
          ),
          const SizedBox(height: 14),
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => _showInfo(context, tr('खुला IPO', 'Open IPO'),
                tr('लाइभ IPO डाटा जोड्न बाँकी छ।', 'Live IPO data is not connected yet.')),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFE44848),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(children: [
                const Text('🔴 IPO KHULA HUWA AAHA',
                    style: TextStyle(color: Colors.white,
                        fontWeight: FontWeight.bold, fontSize: 18)),
                Text(tr('खुला IPO अपडेट', 'OPEN IPO – LIVE UPDATES'),
                    style: const TextStyle(color: Colors.white70, fontSize: 11)),
              ]),
            ),
          ),
          const SizedBox(height: 18),
          Text(tr('द्रुत सेवाहरू', 'Quick Services'),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10,
              childAspectRatio: 1.08,
            ),
            itemBuilder: (context, i) => InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => _showInfo(context, services[i].$2,
                  tr('यो स्क्रिनको विकास अर्को चरणमा हुनेछ।',
                     'This screen will be developed in the next phase.')),
              child: Container(
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(14)),
                padding: const EdgeInsets.all(8),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(services[i].$1, color: const Color(0xFF1764CE), size: 28),
                  const SizedBox(height: 7),
                  Text(services[i].$2, textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11,
                          fontWeight: FontWeight.w600, color: Color(0xFF19365F))),
                ]),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white,
                borderRadius: BorderRadius.circular(14)),
            child: Text(tr('नयाँ IPO अपडेट यहाँ देखिनेछ।',
                'Latest IPO updates will appear here.'),
                style: const TextStyle(color: Color(0xFF64748B))),
          ),
          const SizedBox(height: 20),
          const Text('Note: Prototype only. Live IPO API, authentication, database and push notifications are not connected.',
              style: TextStyle(fontSize: 11, color: Colors.blueGrey)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined),
              label: tr('गृह', 'Home')),
          NavigationDestination(icon: const Icon(Icons.show_chart),
              label: 'IPO'),
          NavigationDestination(icon: const Icon(Icons.work_outline),
              label: tr('पोर्टफोलियो', 'Portfolio')),
          NavigationDestination(icon: const Icon(Icons.settings_outlined),
              label: tr('सेवाहरू', 'Services')),
        ],
      ),
    );
  }

  Widget _summaryCard(String label, String value) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFF23477A),
          borderRadius: BorderRadius.circular(12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(color: Color(0xFFD8E7FF), fontSize: 11)),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(color: Colors.white,
            fontSize: 17, fontWeight: FontWeight.bold)),
      ]),
    ),
  );

  void _showInfo(BuildContext context, String title, String message) {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text(title), content: Text(message),
      actions: [TextButton(onPressed: () => Navigator.pop(context),
          child: const Text('OK'))],
    ));
  }
}
