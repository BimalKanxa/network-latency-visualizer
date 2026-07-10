import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  String version = "";

  @override
  void initState() {
    super.initState();
    loadVersion();
  }

  Future<void> loadVersion() async {
    final info = await PackageInfo.fromPlatform();

    setState(() {
      version = info.version;
    });
  }

  Future<void> openGithub() async {
    final uri = Uri.parse(
      "https://github.com/BimalKanxa/network-latency-visualizer",
    );

    if (await canLaunchUrl(uri)) {
      launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                "assets/app_icon.png",
                height: 120,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "PingWatch",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Real-Time Network Latency Visualizer",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text("Version"),
                trailing: Text(version),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.code),
                title: const Text("Built With"),
                subtitle: const Text("Flutter • Go • WebSocket"),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Developer"),
                subtitle: const Text("Bimal Kanxa"),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.public),
                title: const Text("GitHub Repository"),
                trailing: const Icon(Icons.open_in_new),
                onTap: openGithub,
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.article),
                title: const Text("Open Source Licenses"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  showLicensePage(
                    context: context,
                    applicationName: "PingWatch",
                  );
                },
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "© 2026 PingWatch\nMade with ❤️ using Flutter & Go",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}