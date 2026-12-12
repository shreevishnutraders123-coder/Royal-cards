import 'package:flutter/material.dart';

void main() {
  runApp(const RoyalCardsApp());
}

const royalPurple = Color(0xFF24113D);
const royalGold = Color(0xFFE7B84B);
const panel = Color(0xFF35204F);

class RoyalCardsApp extends StatelessWidget {
  const RoyalCardsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Royal Cards',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: royalPurple,
        colorScheme: ColorScheme.fromSeed(
          seedColor: royalGold,
          brightness: Brightness.dark,
          primary: royalGold,
          surface: panel,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: royalPurple,
          foregroundColor: royalGold,
          centerTitle: true,
        ),
        cardTheme: CardTheme(
          color: panel,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFF5B416F)),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final games = <GameInfo>[
      GameInfo('Teen Patti Fair Deal', 'तीन पत्ती के तय Fair Deal मोड', Icons.style),
      GameInfo('Rummy', '13 पत्तों वाला रम्मी', Icons.grid_view),
      GameInfo('Lakdi', '13 राउंड वाला ट्रिक गेम', Icons.auto_awesome),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('ROYAL CARDS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
        actions: [
          IconButton(
            tooltip: 'प्रोफाइल',
            onPressed: () => _open(context, 'प्रोफाइल', 'प्रोफाइल और खाता व्यवस्था अगले चरण में जोड़ी जाएगी।'),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  colors: [Color(0xFF53356D), Color(0xFF2D1745)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: royalGold.withOpacity(.65)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('WELCOME TO ROYAL CARDS', style: TextStyle(color: royalGold, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                  SizedBox(height: 10),
                  Text('दोस्तों के साथ खेलें', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
                  SizedBox(height: 6),
                  Text('तीन कार्ड गेम • एक शानदार टेबल अनुभव'),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('GAMES', style: TextStyle(color: royalGold, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            const SizedBox(height: 10),
            for (final game in games)
              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  leading: CircleAvatar(
                    backgroundColor: royalGold.withOpacity(.16),
                    child: Icon(game.icon, color: royalGold),
                  ),
                  title: Text(game.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(game.subtitle),
                  trailing: const Icon(Icons.chevron_right, color: royalGold),
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => GameScreen(game: game))),
                ),
              ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: royalGold, side: const BorderSide(color: royalGold), padding: const EdgeInsets.all(15)),
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdminPreviewScreen())),
              icon: const Icon(Icons.admin_panel_settings_outlined),
              label: const Text('ADMIN PANEL PREVIEW'),
            ),
            const SizedBox(height: 14),
            const Text(
              'नोट: यह शुरुआती ऐप ढाँचा है। अभी इसमें ऑनलाइन गेम, लॉगिन, सर्वर या वास्तविक Admin नियंत्रण सक्रिय नहीं हैं। सभी कॉइन केवल गैर-नकद वर्चुअल पॉइंट्स के रूप में ही बनाए जाएँगे।',
              style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

class GameInfo {
  final String name;
  final String subtitle;
  final IconData icon;
  const GameInfo(this.name, this.subtitle, this.icon);
}

class GameScreen extends StatelessWidget {
  final GameInfo game;
  const GameScreen({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(game.name)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(game.icon, size: 64, color: royalGold),
          const SizedBox(height: 18),
          Text(game.name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Text(
            'इस गेम का टेबल, चालों का नियम, टाइमर, कार्ड वितरण और मल्टीप्लेयर इंजन अगले विकास चरण में लागू होगा।',
            textAlign: TextAlign.center,
            style: TextStyle(height: 1.6, color: Colors.white70),
          ),
          const SizedBox(height: 24),
          FilledButton.tonal(
            onPressed: () => _open(context, 'Rules & Regulations', '${game.name} के पूरे नियम गेम इंजन लागू करते समय आपके पहले से तय नियमों के अनुसार जोड़े जाएँगे।'),
            child: const Text('RULES & REGULATIONS'),
          ),
        ],
      ),
    );
  }
}

class AdminPreviewScreen extends StatelessWidget {
  const AdminPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ADMIN PANEL')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Icon(Icons.admin_panel_settings, color: royalGold, size: 58),
          SizedBox(height: 16),
          Text('Admin Panel — संरचना', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 14),
          _AdminLine('Super Admin', 'कुल वर्चुअल पॉइंट सप्लाई और सभी Admin का नियंत्रण'),
          _AdminLine('Admin hierarchy', 'अपने अधिकार क्षेत्र और आवंटित वॉलेट तक सीमित'),
          _AdminLine('Player management', 'खिलाड़ी खाते और गेम इतिहास'),
          _AdminLine('Audit log', 'हर पॉइंट बदलाव का रिकॉर्ड'),
          SizedBox(height: 18),
          Text('यह केवल UI preview है। असली लॉगिन, अनुमति-जाँच, डेटाबेस और सर्वर-साइड लेनदेन अभी जोड़े नहीं गए हैं।', style: TextStyle(color: Colors.white70, height: 1.5)),
        ],
      ),
    );
  }
}

class _AdminLine extends StatelessWidget {
  final String title;
  final String detail;
  const _AdminLine(this.title, this.detail);

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: const Icon(Icons.verified_user_outlined, color: royalGold),
      title: Text(title),
      subtitle: Text(detail),
    ),
  );
}

void _open(BuildContext context, String title, String message) {
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(message, textAlign: TextAlign.center, style: const TextStyle(height: 1.6)))),
  )));
}
