import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotesDashboardPage(),
    );
  }
}

class NotesDashboardPage extends StatefulWidget {
  const NotesDashboardPage({super.key});

  @override
  State<NotesDashboardPage> createState() => _NotesDashboardPageState();
}

class _NotesDashboardPageState extends State<NotesDashboardPage> {
  final List<Map<String, String>> _notes = [];
  bool _isSearching = false;

  // ✅ FULLSCREEN ADD NOTE PAGE (no AppBar)
  void _addNote() {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController textController = TextEditingController();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: const Color(0xFFF6F9F4),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: TextField(
                      controller: textController,
                      expands: true,
                      maxLines: null,
                      minLines: null,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: const InputDecoration(
                        hintText: 'Write your note...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: Colors.deepPurple),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          if (textController.text.trim().isNotEmpty) {
                            setState(() {
                              _notes.add({
                                'title': titleController.text.trim().isEmpty
                                    ? 'Untitled'
                                    : titleController.text.trim(),
                                'text': textController.text.trim(),
                                'date': DateFormat('yyyy-MM-dd – hh:mm a')
                                    .format(DateTime.now()),
                              });
                            });
                            Navigator.pop(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple.shade100,
                          foregroundColor: Colors.deepPurple,
                        ),
                        child: const Text("Save"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ✅ FULLSCREEN EDIT NOTE PAGE (no AppBar)
  void _viewNoteContent(int index) {
    final note = _notes[index];
    final TextEditingController titleController =
        TextEditingController(text: note['title']);
    final TextEditingController textController =
        TextEditingController(text: note['text']);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: const Color(0xFFF6F9F4),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: TextField(
                      controller: textController,
                      expands: true,
                      maxLines: null,
                      minLines: null,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: const InputDecoration(
                        labelText: 'Note',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() => _notes.removeAt(index));
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Delete",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: Colors.deepPurple),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _notes[index]['title'] =
                                titleController.text.trim().isEmpty
                                    ? 'Untitled'
                                    : titleController.text.trim();
                            _notes[index]['text'] = textController.text.trim();
                          });
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple.shade100,
                          foregroundColor: Colors.deepPurple,
                        ),
                        child: const Text("Save"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ✅ SEARCH NOTES
  void _startSearch() async {
    setState(() => _isSearching = true);
    await Future.delayed(const Duration(milliseconds: 100));
    await showSearch(
      context: context,
      delegate: NotesSearchDelegate(notes: _notes),
    );
    setState(() => _isSearching = false);
  }

  // ✅ MAIN UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5F0DA),
      appBar: AppBar(
         automaticallyImplyLeading: false, 
         centerTitle: true,
        title: const Text('PERSONAL NOTES'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: _startSearch,
                    child: AbsorbPointer(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search notes...",
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 16),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                CircleAvatar(
                  backgroundColor: Colors.black,
                  child: IconButton(
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: _addNote,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedOpacity(
              opacity: _isSearching ? 0 : 1,
              duration: const Duration(milliseconds: 300),
              child: _notes.isEmpty
                  ? const Center(child: Text('No notes saved yet.'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _notes.length,
                      itemBuilder: (context, index) {
                        final note = _notes[index];
                        return GestureDetector(
                          onTap: () => _viewNoteContent(index),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 4,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Icon(Icons.note, color: Colors.blueAccent),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: Text(
                                      note['title'] ?? 'Untitled',
                                      style: const TextStyle(fontSize: 16),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                Text(
                                  note['date']!.split("–").first.trim(),
                                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

// ✅ SEARCH FEATURE
class NotesSearchDelegate extends SearchDelegate {
  final List<Map<String, String>> notes;
  NotesSearchDelegate({required this.notes});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () => close(context, null),
        icon: const Icon(Icons.arrow_back));
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.trim().isEmpty) {
      return const Center(child: Text("Start typing to search notes."));
    }

    final results = notes
        .where((note) =>
            note['title']!.toLowerCase().contains(query.toLowerCase()) ||
            note['text']!.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return results.isEmpty
        ? const Center(child: Text("No matching notes."))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: results.length,
            itemBuilder: (context, index) {
              final note = results[index];
              return ListTile(
                title: Text(note['title'] ?? 'Untitled'),
                subtitle: Text(note['date']!),
                onTap: () => showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(note['title'] ?? 'Untitled'),
                    content: Text(note['text'] ?? ''),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Close"),
                      )
                    ],
                  ),
                ),
              );
            },
          );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.trim().isEmpty) {
      return const Center(child: Text("Type something to search your notes."));
    }

    final suggestions = notes
        .where((note) =>
            note['title']!.toLowerCase().contains(query.toLowerCase()) ||
            note['text']!.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final note = suggestions[index];
        return ListTile(
          title: Text(note['title'] ?? 'Untitled'),
          onTap: () {
            query = note['title']!;
            showResults(context);
          },
        );
      },
    );
  }
}
