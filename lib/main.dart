
import 'package:flutter/material.dart';

void main() {
  runApp(const WordApp());
}

class WordApp extends StatelessWidget {
  const WordApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WordHome(),
    );
  }
}

// DOCUMENT MODEL
class WordDocument {
  String name;
  final TextEditingController controller;

  WordDocument({
    required this.name,
    String content = '',
  }) : controller = TextEditingController(text: content);
}

class WordHome extends StatefulWidget {
  const WordHome({super.key});

  @override
  State<WordHome> createState() => _WordHomeState();
}

class _WordHomeState extends State<WordHome> {
  String selectedTab = 'Home';

  int selectedDocumentIndex = 0;

  bool isRibbonVisible = false;

  final List<String> tabs = [
    'File',
    'Home',
    'Insert',
    'Draw',
    'Design',
    'Layout',
    'References',
    'Mailings',
    'Review',
    'View',
    'Help',
  ];

  final List<WordDocument> documents = [
    WordDocument(name: 'Document1'),
    WordDocument(name: 'Project Report'),
    WordDocument(name: 'Meeting Notes'),
  ];

  WordDocument get currentDocument =>
      documents[selectedDocumentIndex];

  // RIBBON ITEMS
  final Map<String, List<Map<String, dynamic>>> ribbonItems = {
    'File': [
      {'name': 'New', 'icon': Icons.note_add_outlined},
      {'name': 'Open', 'icon': Icons.folder_open_outlined},
      {'name': 'Save', 'icon': Icons.save_outlined},
      {'name': 'Save As', 'icon': Icons.save_as_outlined},
      {'name': 'Print', 'icon': Icons.print_outlined},
      {'name': 'Share', 'icon': Icons.share_outlined},
    ],

    'Home': [
      {'name': 'Paste', 'icon': Icons.content_paste},
      {'name': 'Cut', 'icon': Icons.content_cut},
      {'name': 'Copy', 'icon': Icons.content_copy},
      {'name': 'Font', 'icon': Icons.font_download_outlined},
      {'name': 'Bold', 'icon': Icons.format_bold},
      {'name': 'Italic', 'icon': Icons.format_italic},
      {'name': 'Underline', 'icon': Icons.format_underline},
      {'name': 'Color', 'icon': Icons.format_color_text},
      {'name': 'Align', 'icon': Icons.format_align_left},
      {'name': 'Bullets', 'icon': Icons.format_list_bulleted},
    ],

    'Insert': [
      {'name': 'Table', 'icon': Icons.table_chart_outlined},
      {'name': 'Picture', 'icon': Icons.image_outlined},
      {'name': 'Shapes', 'icon': Icons.category_outlined},
      {'name': 'Chart', 'icon': Icons.bar_chart},
      {'name': 'Link', 'icon': Icons.link},
      {'name': 'Header', 'icon': Icons.vertical_align_top},
      {'name': 'Footer', 'icon': Icons.vertical_align_bottom},
    ],

    'Draw': [
      {'name': 'Pen', 'icon': Icons.edit},
      {'name': 'Pencil', 'icon': Icons.create},
      {'name': 'Highlighter', 'icon': Icons.highlight},
      {'name': 'Eraser', 'icon': Icons.auto_fix_normal},
      {'name': 'Select', 'icon': Icons.select_all},
    ],

    'Design': [
      {'name': 'Themes', 'icon': Icons.palette_outlined},
      {'name': 'Colors', 'icon': Icons.color_lens_outlined},
      {'name': 'Fonts', 'icon': Icons.font_download},
      {'name': 'Watermark', 'icon': Icons.water_drop_outlined},
      {'name': 'Page Color', 'icon': Icons.format_color_fill},
    ],

    'Layout': [
      {'name': 'Margins', 'icon': Icons.margin},
      {'name': 'Orientation', 'icon': Icons.screen_rotation},
      {'name': 'Size', 'icon': Icons.crop_square},
      {'name': 'Columns', 'icon': Icons.view_column},
      {'name': 'Breaks', 'icon': Icons.call_split},
      {'name': 'Indent', 'icon': Icons.format_indent_increase},
      {'name': 'Spacing', 'icon': Icons.format_line_spacing},
    ],

    'References': [
      {'name': 'Contents', 'icon': Icons.list_alt},
      {'name': 'Footnotes', 'icon': Icons.notes},
      {'name': 'Citations', 'icon': Icons.format_quote},
      {'name': 'Bibliography', 'icon': Icons.library_books},
    ],

    'Mailings': [
      {'name': 'Envelopes', 'icon': Icons.mail_outline},
      {'name': 'Labels', 'icon': Icons.label_outline},
      {'name': 'Recipients', 'icon': Icons.people_outline},
      {'name': 'Merge', 'icon': Icons.merge_type},
    ],

    'Review': [
      {'name': 'Spelling', 'icon': Icons.spellcheck},
      {'name': 'Comments', 'icon': Icons.comment_outlined},
      {'name': 'Track Changes', 'icon': Icons.track_changes},
      {'name': 'Compare', 'icon': Icons.compare_arrows},
    ],

    'View': [
      {'name': 'Read Mode', 'icon': Icons.menu_book_outlined},
      {'name': 'Print Layout', 'icon': Icons.description_outlined},
      {'name': 'Zoom', 'icon': Icons.zoom_in},
      {'name': 'Navigation', 'icon': Icons.navigation},
    ],

    'Help': [
      {'name': 'Help', 'icon': Icons.help_outline},
      {'name': 'Feedback', 'icon': Icons.feedback_outlined},
      {'name': 'Support', 'icon': Icons.support_agent},
    ],
  };

  // SELECT TAB AND TOGGLE RIBBON
  void selectTab(String tab) {
    setState(() {
      if (selectedTab == tab && isRibbonVisible) {
        isRibbonVisible = false;
      } else {
        selectedTab = tab;
        isRibbonVisible = true;
      }
    });
  }

  // HIDE RIBBON
  void hideRibbon() {
    if (isRibbonVisible) {
      setState(() {
        isRibbonVisible = false;
      });
    }
  }

  // CREATE DOCUMENT
  void createDocument() {
    setState(() {
      final number = documents.length + 1;

      documents.add(
        WordDocument(name: 'Document$number'),
      );

      selectedDocumentIndex = documents.length - 1;
      isRibbonVisible = false;
    });
  }

  // SWITCH DOCUMENT
  void switchDocument(int index) {
    setState(() {
      selectedDocumentIndex = index;
      isRibbonVisible = false;
    });
  }

  // CLOSE DOCUMENT
  void closeDocument(int index) {
    if (documents.length == 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('At least one document must remain open'),
        ),
      );
      return;
    }

    setState(() {
      documents[index].controller.dispose();

      documents.removeAt(index);

      if (selectedDocumentIndex > index) {
        selectedDocumentIndex--;
      } else if (selectedDocumentIndex == index) {
        selectedDocumentIndex =
            index >= documents.length
                ? documents.length - 1
                : index;
      }

      isRibbonVisible = false;
    });
  }

  // DOCUMENT BOTTOM SHEET
  void showDocuments() {
    hideRibbon();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Open Documents',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () =>
                          Navigator.pop(sheetContext),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                ...List.generate(documents.length, (index) {
                  final doc = documents[index];

                  final isSelected =
                      selectedDocumentIndex == index;

                  return ListTile(
                    leading: const Icon(
                      Icons.description_outlined,
                      color: Color(0xFF185ABD),
                    ),

                    title: Text(doc.name),

                    trailing: isSelected
                        ? const Icon(
                            Icons.check_circle,
                            color: Color(0xFF185ABD),
                          )
                        : const Icon(Icons.chevron_right),

                    onTap: () {
                      switchDocument(index);
                      Navigator.pop(sheetContext);
                    },
                  );
                }),

                const Divider(),

                ListTile(
                  leading: const Icon(
                    Icons.add_circle_outline,
                    color: Color(0xFF185ABD),
                  ),

                  title: const Text('New Document'),

                  onTap: () {
                    createDocument();
                    Navigator.pop(sheetContext);
                  },
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  // RIBBON PANEL
  Widget buildRibbonPanel() {
    final items = ribbonItems[selectedTab] ?? [];

    return Container(
      width: double.infinity,
      color: const Color(0xFFF7F7F7),
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 12,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: items.map((item) {
            return InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${item['name']} selected'),
                    duration: const Duration(milliseconds: 700),
                  ),
                );
              },

              child: Container(
                width: 85,
                height: 75,
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.all(8),

                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item['icon'] as IconData,
                      size: 25,
                      color: const Color(0xFF185ABD),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      item['name'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // BOTTOM DOCUMENT NAVIGATION
  Widget buildDocumentNavigation() {
    return Container(
      height: 55,

      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade300),
        ),
      ),

      child: Row(
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: documents.length,

              itemBuilder: (context, index) {
                final doc = documents[index];

                final isSelected =
                    selectedDocumentIndex == index;

                return InkWell(
                  onTap: () => switchDocument(index),

                  child: Container(
                    constraints: const BoxConstraints(
                      minWidth: 130,
                      maxWidth: 200,
                    ),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                    ),

                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFFE8F0FE)
                          : Colors.white,

                      border: Border(
                        top: BorderSide(
                          color: isSelected
                              ? const Color(0xFF185ABD)
                              : Colors.transparent,
                          width: 3,
                        ),

                        right: BorderSide(
                          color: Colors.grey.shade200,
                        ),
                      ),
                    ),

                    child: Row(
                      children: [
                        const Icon(
                          Icons.description_outlined,
                          size: 18,
                          color: Color(0xFF185ABD),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: Text(
                            doc.name,
                            overflow: TextOverflow.ellipsis,

                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),

                        InkWell(
                          onTap: () => closeDocument(index),

                          child: const Padding(
                            padding: EdgeInsets.all(5),
                            child: Icon(
                              Icons.close,
                              size: 15,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          IconButton(
            tooltip: 'New Document',
            onPressed: createDocument,

            icon: const Icon(
              Icons.add,
              color: Color(0xFF185ABD),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    for (final doc in documents) {
      doc.controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          // TOP BLUE BAR
          Container(
            height: 55,
            color: const Color(0xFF185ABD),

            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),

            child: Row(
              children: [
                const Icon(
                  Icons.description,
                  color: Colors.white,
                  size: 25,
                ),

                const SizedBox(width: 15),

                InkWell(
                  onTap: showDocuments,

                  child: Row(
                    children: [
                      Text(
                        currentDocument.name,

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                      const Icon(
                        Icons.arrow_drop_down,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                const Icon(
                  Icons.cloud_done,
                  color: Colors.white70,
                  size: 18,
                ),

                const Spacer(),

                SizedBox(
                  width: 220,
                  height: 35,

                  child: TextField(
                    onTap: hideRibbon,

                    decoration: InputDecoration(
                      hintText: 'Search',

                      prefixIcon: const Icon(
                        Icons.search,
                        size: 18,
                      ),

                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.zero,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                const Icon(
                  Icons.comment_outlined,
                  color: Colors.white,
                ),

                const SizedBox(width: 20),

                const Icon(
                  Icons.edit_outlined,
                  color: Colors.white,
                ),

                const SizedBox(width: 20),

                const Icon(
                  Icons.share_outlined,
                  color: Colors.white,
                ),

                const SizedBox(width: 20),

                const CircleAvatar(
                  radius: 17,
                  backgroundColor: Colors.white,

                  child: Text(
                    'U',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
          ),

          // TOP TABS
          Container(
            height: 46,
            color: Colors.white,

            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,

              child: Row(
                children: tabs.map((tab) {
                  final isSelected = selectedTab == tab;

                  return InkWell(
                    onTap: () => selectTab(tab),

                    child: Container(
                      height: 46,

                      alignment: Alignment.center,

                      padding: const EdgeInsets.symmetric(
                        horizontal: 17,
                      ),

                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isSelected
                                ? const Color(0xFF185ABD)
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),

                      child: Text(
                        tab,

                        style: TextStyle(
                          fontSize: 14,

                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,

                          color: isSelected
                              ? const Color(0xFF185ABD)
                              : Colors.black87,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const Divider(height: 1),

          // COLLAPSIBLE RIBBON
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,

            child: isRibbonVisible
                ? buildRibbonPanel()
                : const SizedBox(width: double.infinity),
          ),

          if (isRibbonVisible)
            const Divider(height: 1),

          // DOCUMENT WORKSPACE
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,

              onTap: hideRibbon,

              child: Container(
                width: double.infinity,
                color: const Color(0xFFF4F4F4),

                padding: const EdgeInsets.all(15),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      currentDocument.name,

                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Expanded(
                      child: Center(
                        child: Container(
                          width: 600,
                          color: Colors.white,

                          padding: const EdgeInsets.all(30),

                          child: TextField(
                            controller: currentDocument.controller,

                            maxLines: null,
                            expands: true,

                            textAlignVertical:
                                TextAlignVertical.top,

                            decoration: const InputDecoration(
                              hintText:
                                  'Start typing your document...',
                              border: InputBorder.none,
                            ),

                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // BOTTOM DOCUMENT NAVIGATION
          buildDocumentNavigation(),
        ],
      ),
    );
  }
}
