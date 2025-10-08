import 'package:flutter/material.dart';
import 'package:uni_links/uni_links.dart';
import 'dart:async';

void main() {
  runApp(const DeepLinkDemo());
}

class DeepLinkDemo extends StatefulWidget {
  const DeepLinkDemo({super.key});

  @override
  State<DeepLinkDemo> createState() => _DeepLinkDemoState();
}

class _DeepLinkDemoState extends State<DeepLinkDemo> {
  StreamSubscription? _sub;
  String _link = "No link opened yet";

  @override
  void initState() {
    super.initState();
    _handleIncomingLinks();
  }

  // Menangani link masuk
  void _handleIncomingLinks() {
    _sub = uriLinkStream.listen((Uri? uri) {
      if (!mounted || uri == null) return;
      setState(() => _link = uri.toString());
      _navigateFromUri(uri);
    }, onError: (err) {
      setState(() {
        _link = 'Error: $err';
      });
    });
  }

  // Fungsi untuk berpindah halaman berdasarkan URI
  void _navigateFromUri(Uri uri) {
    if (uri.host == 'details') {
      final id = uri.pathSegments.isNotEmpty ? uri.pathSegments[0] : 'unknown';
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailScreen(id: id)),
      );
    } else if (uri.host == 'profile') {
      final username =
          uri.pathSegments.isNotEmpty ? uri.pathSegments[0] : 'guest';
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProfileScreen(username: username)),
      );
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deep Link Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Deep Link Demo'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.link, size: 60, color: Colors.blue),
                const SizedBox(height: 20),
                Text(
                  _link == "No link opened yet"
                      ? "Belum ada deep link dibuka."
                      : "You opened link: $_link",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    final uri = Uri.parse("myapp://details/42");
                    _navigateFromUri(uri);
                  },
                  child: const Text("Simulate Details Link"),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    final uri = Uri.parse("myapp://profile/alex");
                    _navigateFromUri(uri);
                  },
                  child: const Text("Simulate Profile Link"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================
// SCREEN DETAIL
// ============================
class DetailScreen extends StatelessWidget {
  final String id;
  const DetailScreen({required this.id, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Details')),
      body: Center(child: Text('You opened item ID: $id')),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final String username;
  const ProfileScreen({required this.username, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Center(child: Text('Hello, $username!')),
    );
  }
}
