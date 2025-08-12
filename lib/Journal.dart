import 'package:flutter/material.dart';
import 'add_journal.dart';

class JournalPage extends StatefulWidget {
  final String username;

  const JournalPage({super.key, required this.username});

  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  List<Map<String, String>> journalEntries = [];

  void _onBottomNavTap(BuildContext context, int index) {
    final labels = ['Home', 'Weather', 'Money', 'Profile'];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${labels[index]} tapped')),
    );
  }

  // Add New
  void _navigateToAddJournal() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddJournalPage()),
    );

    if (result != null && result is Map<String, String>) {
      setState(() {
        journalEntries.add(result);
      });
    }
  }

  // Edit Existing
  void _navigateToEditJournal(int index) async {
    final currentEntry = journalEntries[index];
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddJournalPageWithData(
          title: currentEntry['title'] ?? '',
          content: currentEntry['content'] ?? '',
        ),
      ),
    );

    if (result != null && result is Map<String, String>) {
      setState(() {
        journalEntries[index] = result;
      });
    }
  }

  // Delete
  void _deleteJournal(int index) {
    setState(() {
      journalEntries.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Personal App',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 104, 17),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),

      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'images/background.jpg',
              fit: BoxFit.cover,
            ),
          ),

          ListView(
            padding: const EdgeInsets.only(top: 100, bottom: 120, left: 24, right: 24),
            children: [
              const Text(
                'Journal',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: const TextStyle(color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'Last Journal Entry:',
                style: TextStyle(
                  color: Colors.black87,
                  fontStyle: FontStyle.italic,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 12),

              if (journalEntries.isEmpty)
                const Text(
                  'No journal entries yet.',
                  style: TextStyle(color: Colors.black54),
                )
              else
                Column(
                  children: journalEntries.asMap().entries.map((entry) {
                    int index = entry.key;
                    Map<String, String> data = entry.value;

                    return Card(
                      color: Colors.white.withOpacity(0.9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        title: Text(data['title'] ?? ''),
                        subtitle: Text(data['content'] ?? ''),
                        onTap: () => _navigateToEditJournal(index), // click to edit
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteJournal(index),
                        ),
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFF6811),
        onPressed: _navigateToAddJournal,
        child: const Icon(Icons.edit, color: Colors.white),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFFD47B00),
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        currentIndex: 1,
        onTap: (index) => _onBottomNavTap(context, index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.cloud), label: 'Weather'),
          BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'Money'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// New Page for Editing
class AddJournalPageWithData extends StatefulWidget {
  final String title;
  final String content;

  const AddJournalPageWithData({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  State<AddJournalPageWithData> createState() => _AddJournalPageWithDataState();
}

class _AddJournalPageWithDataState extends State<AddJournalPageWithData> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;

  void _saveJournal() {
    if (_titleController.text.isNotEmpty && _contentController.text.isNotEmpty) {
      Navigator.pop(context, {
        'title': _titleController.text,
        'content': _contentController.text,
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.title);
    _contentController = TextEditingController(text: widget.content);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Journal')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: TextField(
                controller: _contentController,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(
                  hintText: 'Write your journal here...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _saveJournal,
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF6811)),
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
