import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Flutter Layout Assignment';

    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(title: appTitle),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const ImageSection(image: 'images/lake.png'),
            const TitleSection(
              name: 'Oeschinen Lake Campground',
              location: 'Kandersteg, Switzerland',
            ),
            ButtonSection(
              onCall: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const CallPage(),
                  ),
                );
              },
              onRoute: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const RoutePage(),
                  ),
                );
              },
              onShare: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const SharePage(),
                  ),
                );
              },
            ),
            const TextSection(
              description:
                  'Lake Oeschinen is a beautiful alpine lake near Kandersteg '
                  'in the Bernese Alps of Switzerland. Visitors can reach the '
                  'lake by taking a gondola from Kandersteg and then walking '
                  'along a marked trail through mountain pastures and pine forest. '
                  'The area is known for its clear water, mountain scenery, '
                  'walking trails, and outdoor activities.',
            ),
          ],
        ),
      ),
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[600])),
              ],
            ),
          ),
          const FavoriteWidget(),
        ],
      ),
    );
  }
}

class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true;
  int _favoriteCount = 41;

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: _isFavorited
              ? const Icon(Icons.star)
              : const Icon(Icons.star_border),
          color: Colors.red[500],
          onPressed: _toggleFavorite,
        ),
        SizedBox(width: 18, child: Text('$_favoriteCount')),
      ],
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({
    super.key,
    required this.onCall,
    required this.onRoute,
    required this.onShare,
  });

  final VoidCallback onCall;
  final VoidCallback onRoute;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;

    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(
            color: color,
            icon: Icons.call,
            label: 'CALL',
            onPressed: onCall,
          ),
          ButtonWithText(
            color: color,
            icon: Icons.near_me,
            label: 'ROUTE',
            onPressed: onRoute,
          ),
          ButtonWithText(
            color: color,
            icon: Icons.share,
            label: 'SHARE',
            onPressed: onShare,
          ),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      width: double.infinity,
      height: 240,
      fit: BoxFit.cover,
    );
  }
}

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  static const List<ContactInfo> contacts = [
    ContactInfo(name: 'Aline Uwase', phone: '+250 7XX XXX 001'),
    ContactInfo(name: 'Eric Niyonzima', phone: '+250 7XX XXX 002'),
    ContactInfo(name: 'Grace Mukamana', phone: '+250 7XX XXX 003'),
    ContactInfo(name: 'David Ishimwe', phone: '+250 7XX XXX 004'),
    ContactInfo(name: 'Marie Claire', phone: '+250 7XX XXX 005'),
    ContactInfo(name: 'Kevin Habimana', phone: '+250 7XX XXX 006'),
    ContactInfo(name: 'Esther Uwamahoro', phone: '+250 7XX XXX 007'),
    ContactInfo(name: 'Samuel Nkurunziza', phone: '+250 7XX XXX 008'),
    ContactInfo(name: 'Beatrice Nyirahabimana', phone: '+250 7XX XXX 009'),
    ContactInfo(name: 'Patrick Mugisha', phone: '+250 7XX XXX 010'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CALL - Contact List')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ContactCard(contact: contacts[index]);
        },
      ),
    );
  }
}

class ContactInfo {
  const ContactInfo({required this.name, required this.phone});

  final String name;
  final String phone;
}

class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.contact});

  final ContactInfo contact;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: CircleAvatar(child: Text(contact.name.substring(0, 1))),
        title: Text(contact.name),
        subtitle: Text(contact.phone),
        trailing: const Icon(Icons.call, color: Colors.green),
      ),
    );
  }
}

class RoutePage extends StatelessWidget {
  const RoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ROUTE - How to Get There')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ImageSection(image: 'images/lake.png'),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Route to Oeschinen Lake',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  ListTile(
                    leading: Icon(Icons.train),
                    title: Text('Travel to Kandersteg'),
                    subtitle: Text('Start in the village of Kandersteg.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.directions_transit),
                    title: Text('Take the gondola'),
                    subtitle: Text(
                      'Use the gondola toward the Oeschinen area.',
                    ),
                  ),
                  ListTile(
                    leading: Icon(Icons.directions_walk),
                    title: Text('Walk to the lake'),
                    subtitle: Text(
                      'Follow the marked walking trail through the '
                      'mountain landscape to reach the lake.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SharePage extends StatelessWidget {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SHARE - Lake Oeschinen')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const ImageSection(image: 'images/lake.png'),
            const Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Share this beautiful destination',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Lake Oeschinen in Kandersteg, Switzerland. '
                    'A wonderful place to enjoy alpine scenery and nature.',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.share, size: 34, color: Colors.blue),
                      Icon(Icons.email, size: 34, color: Colors.red),
                      Icon(Icons.link, size: 34, color: Colors.teal),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
