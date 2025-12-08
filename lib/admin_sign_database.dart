// File: lib/admin_sign_database.dart
import 'package:flutter/material.dart';

class AdminSignDatabase extends StatefulWidget {
  const AdminSignDatabase({super.key});

  @override
  State<AdminSignDatabase> createState() => _AdminSignDatabaseState();
}

class _AdminSignDatabaseState extends State<AdminSignDatabase> {
  // Theme colors (same yellow used in other screens)
  static const Color brandYellow = Color(0xFFFFD400);
  static const Color screenBg = Colors.white;
  static const Color pageBg = Color(0xFFF7F7F8);
  static const Color softInput = Color(0xFFF5F5F6);
  static const Color cardShadow = Color(0xFF000000);

  final TextEditingController _searchController = TextEditingController();

  // Use id as string for stable selection & highlighting
  int _nextId = 7;
  List<Map<String, String>> _allSigns = [];
  List<Map<String, String>> _filtered = [];

  // selection/delete
  final Set<String> _selectedWords = {};
  bool _selectionMode = false;

  // highlight recently added ids
  final Set<String> _highlightedIds = {};

  // pagination mocks
  int currentPage = 1;
  final int perPage = 6;
  final int totalItems = 450;

  @override
  void initState() {
    super.initState();
    // initial mock items
    _allSigns = [
      {
        'id': '1',
        'word': 'Hello',
        'category': 'Greeting',
        'last': '2025-11-01',
        'usage': '1246',
        'status': 'Live',
        'animation': 'wave'
      },
      {
        'id': '2',
        'word': 'Thank you',
        'category': 'Courtesy',
        'last': '2025-10-12',
        'usage': '1246',
        'status': 'Live',
        'animation': 'bow'
      },
      {
        'id': '3',
        'word': 'Help',
        'category': 'Emergency',
        'last': '2025-10-12',
        'usage': '1089',
        'status': 'Live',
        'animation': 'raise_hand'
      },
      {
        'id': '4',
        'word': 'Yes',
        'category': 'Basic',
        'last': '2025-10-12',
        'usage': '1000',
        'status': 'Live',
        'animation': 'nod'
      },
      {
        'id': '5',
        'word': 'Accident',
        'category': 'Emergency',
        'last': '2025-10-12',
        'usage': '1089',
        'status': 'Live',
        'animation': 'alarm'
      },
      {
        'id': '6',
        'word': 'Please',
        'category': 'Courtesy',
        'last': '2025-10-12',
        'usage': '1089',
        'status': 'Live',
        'animation': 'please'
      },
    ];
    _filtered = List.from(_allSigns);
    _searchController.addListener(_onSearchChanged);
    _nextId = 7;
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final q = _searchController.text.toLowerCase().trim();
    setState(() {
      if (q.isEmpty) {
        _filtered = List.from(_allSigns);
      } else {
        _filtered = _allSigns.where((s) {
          final word = (s['word'] ?? '').toLowerCase();
          final cat = (s['category'] ?? '').toLowerCase();
          final anim = (s['animation'] ?? '').toLowerCase();
          return word.contains(q) || cat.contains(q) || anim.contains(q);
        }).toList();
      }
    });
  }

  // ----------------- Selection / Delete -----------------
  void _enterSelectionMode() {
    setState(() => _selectionMode = true);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Selection mode: choose items to delete.')));
  }

  void _onDeletePressed() {
    if (!_selectionMode) {
      _enterSelectionMode();
    } else {
      _confirmAndDeleteSelected();
    }
  }

  void _cancelSelectionMode() {
    setState(() {
      _selectionMode = false;
      _selectedWords.clear();
    });
  }

  Future<void> _confirmAndDeleteSelected() async {
    if (_selectedWords.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No signs selected to delete.')));
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete selected signs?'),
        content: Text('Delete ${_selectedWords.length} selected sign(s)? This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        _allSigns.removeWhere((s) => _selectedWords.contains(s['word']));
        _filtered.removeWhere((s) => _selectedWords.contains(s['word']));
        _selectedWords.clear();
        _selectionMode = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Selected signs deleted.')));
    }
  }

  // ----------------- Add Sign -----------------
  void _showAddDialog() {
    final TextEditingController wordCtrl = TextEditingController();
    final TextEditingController categoryCtrl = TextEditingController();
    final TextEditingController usageCtrl = TextEditingController();
    String status = 'Live';
    final List<String> animations = ['wave', 'bow', 'raise_hand', 'nod', 'alarm', 'please', 'none'];
    String selectedAnimation = animations.first;

    showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setStateDialog) {
          return AlertDialog(
            title: const Text('Add new sign'),
            content: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: wordCtrl,
                    decoration: const InputDecoration(labelText: 'Word', hintText: 'e.g. Goodbye'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: categoryCtrl,
                    decoration: const InputDecoration(labelText: 'Category', hintText: 'e.g. Greeting'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: usageCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Usage (number)', hintText: 'e.g. 100'),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('Status: ', style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(width: 8),
                      DropdownButton<String>(
                        value: status,
                        items: const [
                          DropdownMenuItem(value: 'Live', child: Text('Live')),
                          DropdownMenuItem(value: 'Draft', child: Text('Draft')),
                        ],
                        onChanged: (v) {
                          if (v != null) setStateDialog(() => status = v);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('Animation: ', style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(width: 8),
                      DropdownButton<String>(
                        value: selectedAnimation,
                        items: animations.map((a) => DropdownMenuItem(value: a, child: Text(a))).toList(),
                        onChanged: (v) {
                          if (v != null) setStateDialog(() => selectedAnimation = v);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: brandYellow, foregroundColor: Colors.black),
                onPressed: () {
                  final word = wordCtrl.text.trim();
                  if (word.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Word required')));
                    return;
                  }

                  final now = DateTime.now();
                  final yyyy = now.year.toString().padLeft(4, '0');
                  final mm = now.month.toString().padLeft(2, '0');
                  final dd = now.day.toString().padLeft(2, '0');
                  final dateStr = '$yyyy-$mm-$dd';

                  final newSign = <String, String>{
                    'id': (_nextId++).toString(),
                    'word': word,
                    'category': categoryCtrl.text.trim().isEmpty ? 'General' : categoryCtrl.text.trim(),
                    'last': dateStr,
                    'usage': usageCtrl.text.trim().isEmpty ? '0' : usageCtrl.text.trim(),
                    'status': status,
                    'animation': selectedAnimation,
                  };

                  setState(() {
                    _allSigns.insert(0, newSign);
                    _filtered = List.from(_allSigns);
                    _highlightedIds.add(newSign['id']!);
                  });

                  // remove highlight after short delay
                  Future.delayed(const Duration(milliseconds: 1200), () {
                    setState(() => _highlightedIds.remove(newSign['id']));
                  });

                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sign added')));
                },
                child: const Text('Add'),
              ),
            ],
          );
        });
      },
    );
  }

  // ----------------- Export -----------------
  void _showExportDialog() {
    final Set<String> exports = {};
    showDialog<void>(
      context: context,
      builder: (ctx) {
        final signs = List<Map<String, String>>.from(_allSigns);
        return StatefulBuilder(builder: (context, setStateDialog) {
          return AlertDialog(
            title: const Text('Export sign animations'),
            content: SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Select signs whose animations you want to export / download.'),
                  const SizedBox(height: 12),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: signs.length,
                      itemBuilder: (context, i) {
                        final s = signs[i];
                        final id = s['id']!;
                        return CheckboxListTile(
                          title: Text(s['word'] ?? ''),
                          subtitle: Text('Animation: ${s['animation'] ?? 'none'}'),
                          value: exports.contains(id),
                          onChanged: (v) => setStateDialog(() {
                            if (v == true)
                              exports.add(id);
                            else
                              exports.remove(id);
                          }),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: brandYellow, foregroundColor: Colors.black),
                onPressed: () {
                  if (exports.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No signs selected for export')));
                  } else {
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Exported ${exports.length} sign(s) (mock)')));
                    // TODO: implement real export logic
                  }
                },
                child: const Text('Export Selected'),
              ),
            ],
          );
        });
      },
    );
  }

  // ----------------- UI helpers -----------------
  Widget _statusPillWidget(String text) {
    final isActive = text.toLowerCase() == 'active' || text.toLowerCase() == 'live';
    final bg = isActive ? const Color(0xFFFFF7EE) : const Color(0xFFF5F6F8);
    final border = isActive ? brandYellow.withOpacity(0.6) : Colors.grey.shade300;
    final txt = isActive ? Colors.orange.shade900 : Colors.black87;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Text(text, style: TextStyle(color: txt, fontWeight: FontWeight.w700, fontSize: 13)),
    );
  }

  Widget _rowItem(Map<String, String> data) {
    const titleStyle = TextStyle(fontWeight: FontWeight.w600, fontSize: 14);
    const valueStyle = TextStyle(color: Colors.black87, fontSize: 14);
    const mutedStyle = TextStyle(color: Colors.black54, fontSize: 13);

    final word = data['word'] ?? '';
    final isSelected = _selectedWords.contains(word);
    final id = data['id'] ?? '';
    final highlight = _highlightedIds.contains(id);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 420),
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: screenBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: highlight ? brandYellow : Colors.grey.shade200, width: highlight ? 2 : 1),
        boxShadow: [BoxShadow(color: cardShadow.withOpacity(0.03), blurRadius: highlight ? 10 : 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (_selectionMode)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Checkbox(
                value: isSelected,
                onChanged: (v) {
                  setState(() {
                    if (v == true)
                      _selectedWords.add(word);
                    else
                      _selectedWords.remove(word);
                  });
                },
              ),
            ),
          Expanded(flex: 2, child: Text(word, style: titleStyle, maxLines: 2, overflow: TextOverflow.ellipsis)),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['last'] ?? '', style: mutedStyle, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Text('Usage: ${data['usage'] ?? ''} • Anim: ${data['animation'] ?? 'none'}', style: valueStyle, maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: _statusPillWidget(data['status'] ?? ''),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ----------------- Top UI (title area) -----------------
  Widget _topSection() {
    // Title area with brand yellow background
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('Sign language Database', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.black)),
              SizedBox(height: 6),
              Text('Manage your Signs animation & Dataset', style: TextStyle(color: Colors.black87, fontSize: 13)),
            ]),
          ),
          if (_selectionMode)
            Row(
              children: [
                TextButton(onPressed: _cancelSelectionMode, child: const Text('Cancel', style: TextStyle(color: Colors.black))),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _selectedWords.isNotEmpty ? _confirmAndDeleteSelected : null,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
                  child: Text('Delete${_selectedWords.isNotEmpty ? ' (${_selectedWords.length})' : ''}'),
                ),
              ],
            )
          else
            Row(
              children: [
                ElevatedButton(
                  onPressed: _showAddDialog,
                  style: ElevatedButton.styleFrom(backgroundColor: screenBg, foregroundColor: Colors.black),
                  child: const Text('Add'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _onDeletePressed,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
                  child: const Text('Delete'),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _searchAndActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(color: softInput, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade200)),
              child: Row(
                children: [
                  Icon(Icons.search, color: brandYellow.withOpacity(0.95)),
                  const SizedBox(width: 8),
                  Expanded(child: TextField(controller: _searchController, decoration: const InputDecoration(hintText: 'Search', border: InputBorder.none, isDense: true))),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            height: 40,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Filter not implemented (placeholder)')));
              },
              icon: const Icon(Icons.tune, size: 16),
              label: const Text('Filter', style: TextStyle(fontSize: 13)),
              style: ElevatedButton.styleFrom(backgroundColor: brandYellow.withOpacity(0.12), foregroundColor: Colors.black, elevation: 0),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            height: 40,
            child: ElevatedButton.icon(
              onPressed: _showExportDialog,
              icon: const Icon(Icons.download, size: 16),
              label: const Text('Export', style: TextStyle(fontSize: 13)),
              style: ElevatedButton.styleFrom(backgroundColor: brandYellow.withOpacity(0.12), foregroundColor: Colors.black, elevation: 0),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerRowWidget() {
    const headerStyle = TextStyle(fontWeight: FontWeight.w800, fontSize: 15);
    return Container(
      color: screenBg,
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
      child: Row(
        children: [
          Expanded(flex: 2, child: const Text('Word', style: headerStyle)),
          Expanded(flex: 3, child: const Text('Last updated', style: headerStyle)),
          Expanded(
            flex: 2,
            child: Align(alignment: Alignment.centerRight, child: Padding(padding: const EdgeInsets.only(right: 16), child: const Text('Status', style: headerStyle))),
          ),
        ],
      ),
    );
  }

  Widget _paginationFooter() {
    final bool canGoPrevious = currentPage > 1;
    final bool canGoNext = (currentPage * perPage) < totalItems;

    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 30),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(color: screenBg, borderRadius: BorderRadius.circular(12), border: Border.all(color: brandYellow.withOpacity(0.06))),
            child: Column(
              children: [
                const Text('Total Signs', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.black87)),
                const SizedBox(height: 6),
                Text('$totalItems', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.black87)),
              ],
            ),
          ),
          const Spacer(),
          SizedBox(
            height: 44,
            child: ElevatedButton(
              onPressed: canGoPrevious ? () => setState(() => currentPage = (currentPage > 1) ? currentPage - 1 : 1) : null,
              style: ElevatedButton.styleFrom(backgroundColor: canGoPrevious ? screenBg : Colors.grey.shade300, foregroundColor: canGoPrevious ? Colors.black : Colors.black38),
              child: const Text('Previous', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            height: 44,
            child: ElevatedButton(
              onPressed: canGoNext ? () => setState(() => currentPage = currentPage + 1) : null,
              style: ElevatedButton.styleFrom(backgroundColor: canGoNext ? screenBg : Colors.grey.shade300, foregroundColor: canGoNext ? Colors.black : Colors.black38),
              child: const Text('Next', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: brandYellow,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Sign Database', style: TextStyle(color: Colors.black87, fontSize: 18, fontWeight: FontWeight.w700)),
      ),
      body: Column(
        children: [
          _topSection(),
          const SizedBox(height: 4),
          _searchAndActions(),
          const SizedBox(height: 6),
          _headerRowWidget(),
          const Divider(height: 6, thickness: 1),
          Expanded(
            child: _filtered.isEmpty
                ? SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: const [
                    Icon(Icons.search_off, size: 48, color: Colors.black26),
                    SizedBox(height: 12),
                    Text('No signs found', style: TextStyle(color: Colors.black54)),
                  ],
                ),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.only(bottom: 12),
              itemCount: _filtered.length,
              itemBuilder: (context, index) {
                final row = _filtered[index];
                return GestureDetector(
                  onLongPress: () {
                    setState(() {
                      _selectionMode = true;
                      _selectedWords.add(row['word'] ?? '');
                    });
                  },
                  child: _rowItem(row),
                );
              },
            ),
          ),
          _paginationFooter(),
        ],
      ),
    );
  }
}
