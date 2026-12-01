import 'package:flutter/material.dart';

void main() {
  runApp(const InfloushApp());
}

class InfloushApp extends StatelessWidget {
  const InfloushApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Infloush',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const InfloushHomeScreen(),
    );
  }
}

class InfloushHomeScreen extends StatefulWidget {
  const InfloushHomeScreen({super.key});

  @override
  State<InfloushHomeScreen> createState() => _InfloushHomeScreenState();
}

class _InfloushHomeScreenState extends State<InfloushHomeScreen> {
  final TextEditingController _topicController = TextEditingController();
  String _selectedFormat = 'Reels';
  Map<String, String>? _draftPreview;
  String? _errorText;

  final List<String> _formats = ['Reels', 'Shorts', 'Post'];

  void _createDraft() {
    final topic = _topicController.text.trim();
    if (topic.isEmpty) {
      setState(() {
        _errorText = 'Pehle koi topic ya idea likhein.';
        _draftPreview = null;
      });
      return;
    }

    setState(() {
      _errorText = null;
      _draftPreview = {
        'format': _selectedFormat,
        'title': '$topic — $_selectedFormat Draft',
        'hook': 'Kya aapko pata hai $topic ke baare mein yeh zaroori baat?',
        'caption':
            '$topic par ek quick $_selectedFormat. Aapka kya opinion hai? Comment mein batayein! #Infloush #$_selectedFormat',
      };
    });
  }

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Infloush',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Kya banana hai aaj?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _topicController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Topic ya Idea likhein',
                hintText: 'e.g., Mobile battery bachane ke 3 aasaan tareeke',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: _formats.map((format) {
                final selected = _selectedFormat == format;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(format),
                    selected: selected,
                    onSelected: (_) {
                      setState(() {
                        _selectedFormat = format;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _createDraft,
              icon: const Icon(Icons.bolt),
              label: const Text('Create Draft'),
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorText!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (_draftPreview != null) ...[
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _draftPreview!['title']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Hook:',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(_draftPreview!['hook']!),
                      const SizedBox(height: 10),
                      const Text(
                        'Caption:',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(_draftPreview!['caption']!),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
