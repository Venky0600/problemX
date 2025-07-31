// import 'package:flutter/material.dart';
// import 'package:problemx/pages/profile_details/profile_details.dart';
// import 'package:problemx/pages/profile_details/problem_details.dart';

// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});

//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }

// class _SearchScreenState extends State<SearchScreen>
//     with TickerProviderStateMixin {
//   final TextEditingController _controller = TextEditingController();

//   final List<Map<String, dynamic>> _userProfiles = [
//   {
//     'name': 'Alice mavrin',
//     'position': 'Software engineer',
//     'company': 'Tcs pyt',
//     'location': 'Hyderabad',
//     'collaborations': '0',
//     'posts': '6',
//     'level': '2',
//     'achievements': '0',
//     'rewards': '0',
//     'imageUrl': 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_960_720.png',
//     'skills': ['Flutter', 'Firebase', 'UI Design'],
//   },
// ];


//   final List<Map<String, dynamic>> _problemStatements = [
//     {
//       'name': 'Smart Parking System',
//       'statement': 'A system to help users find parking using sensors and a mobile app. This system reduces congestion and saves fuel by providing real-time parking availability.',
//       'skills': ['IoT', 'Sensors', 'App Dev'],
//       'ideas': [
//         'Use RFID or ultrasonic sensors to detect vacant slots',
//         'Mobile app with real-time updates and navigation to available spots',
//         'Predict parking trends using machine learning',
//         'Payment integration for automated billing',
//       ],
//       'imageUrl': 'https://via.placeholder.com/150',
//     },
//     {
//       'name': 'Food Waste Management',
//       'statement': 'A solution to track, reduce, and redistribute food waste from households, restaurants, and supermarkets. Aims to promote sustainability and reduce hunger.',
//       'skills': ['ML', 'Data Analysis'],
//       'ideas': [
//         'AI to forecast food consumption and reduce over-purchasing',
//         'Connect surplus food suppliers with NGOs via a matching algorithm',
//         'Gamified app for households to track and reduce waste',
//         'Real-time donation alerts to nearby NGOs or shelters',
//       ],
//       'imageUrl': 'https://via.placeholder.com/150',
//     },
//     {
//       'name': 'Healthcare Chatbot',
//       'statement': 'An AI-based chatbot to assist patients with medical queries and direct them to the appropriate healthcare services. Available 24/7 for initial consultation.',
//       'skills': ['AI', 'NLP'],
//       'ideas': [
//         'Symptom checker using AI with risk-level analysis',
//         'Voice-enabled support for elderly and visually impaired users',
//         'Chat-based prescription refill reminders and doctor scheduling',
//         'Integration with wearable health devices for real-time alerts',
//       ],
//       'imageUrl': 'https://via.placeholder.com/150',
//     },
//   ];

//   late final List<Map<String, dynamic>> _suggestedUserSearches;
//   late final List<Map<String, dynamic>> _suggestedProblemSearches;

//   late TabController _tabController;

//   List<Map<String, dynamic>> _searchResults = [];
//   List<Map<String, dynamic>> _recentUserSearches = [];
//   List<Map<String, dynamic>> _recentProblemSearches = [];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);

//     _suggestedUserSearches = _userProfiles
//         .where((user) =>
//             ['Alice mavrin','John Davis','Charlie Brown']
//                 .contains(user['name']))
//         .toList();

//     _suggestedProblemSearches = _problemStatements;  
//   }

//   void _search(String query) {
//     if (query.isEmpty) {
//       setState(() {
//         _searchResults.clear();
//       });
//       return;
//     }

//     List<Map<String, dynamic>> source =
//         _tabController.index == 0 ? _userProfiles : _problemStatements;

//     List<Map<String, dynamic>> results = source
//         .where((item) =>
//             item['name'].toLowerCase().contains(query.toLowerCase()))
//         .toList();

//     setState(() {
//       _searchResults = results;
//     });
//   }

//   void _select(Map<String, dynamic> item) {
//     if (_tabController.index == 0) {
//       if (!_recentUserSearches.contains(item)) {
//         _recentUserSearches.insert(0, item);
//         if (_recentUserSearches.length > 5) {
//           _recentUserSearches = _recentUserSearches.sublist(0, 5);
//         }
//       }

//     Navigator.push(
//      context,
//      MaterialPageRoute(
//       builder: (_) => ProfileDetails(user: item),
//   ),
// );

//     } else {
//       if (!_recentProblemSearches.contains(item)) {
//         _recentProblemSearches.insert(0, item);
//         if (_recentProblemSearches.length > 5) {
//           _recentProblemSearches = _recentProblemSearches.sublist(0, 5);
//         }
//       }

//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => ProblemDetails(problem: item),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final showRecents = _controller.text.isEmpty;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Search'),
//         bottom: TabBar(
//           controller: _tabController,
//           onTap: (_) {
//             setState(() {
//               _controller.clear();
//               _searchResults.clear();
//             });
//           },
//           labelStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//           tabs: const [
//             Tab(text: 'Users'),
//             Tab(text: 'Problem statements'),
//           ],
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             Column(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.blue.shade100,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Icon(Icons.search, size: 40, color: Colors.blue),
//                 ),
//                 const SizedBox(height: 12),
//                 const Text(
//                   'Discover & Connect',
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text(
//                   'Find innovative problems to solve, cutting-edge technologies to explore, and brilliant minds to collaborate with.',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
//             TextField(
//               controller: _controller,
//               decoration: InputDecoration(
//                 hintText: _tabController.index == 0
//                     ? 'Search users...'
//                     : 'Search problem statements...',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 prefixIcon: const Icon(Icons.search),
//                 suffixIcon: _controller.text.isNotEmpty
//                     ? IconButton(
//                         icon: const Icon(Icons.clear),
//                         onPressed: () {
//                           _controller.clear();
//                           _search('');
//                         },
//                       )
//                     : null,
//               ),
//               onChanged: _search,
//             ),
//             const SizedBox(height: 16),
//             Expanded(
//               child: showRecents ? _buildRecents() : _buildResults(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildResults() {
//   if (_searchResults.isEmpty) {
//     return const Center(child: Text('No matches found.'));
//   }

//   return ListView.builder(
//     itemCount: _searchResults.length,
//     itemBuilder: (context, index) {
//       final item = _searchResults[index];

//       final String imageUrl = item['imageUrl'] ??
//           'https://cdn-icons-png.flaticon.com/512/3135/3135823.png';

//       return ListTile(
//         leading: CircleAvatar(
//           backgroundImage: NetworkImage(imageUrl),
//         ),
//         title: Text(item['name']),
//         onTap: () => _select(item),
//       );
//     },
//   );
// }


//   Widget _buildRecents() {
//     final recents = _tabController.index == 0
//         ? _recentUserSearches
//         : _recentProblemSearches;

//     final suggestions = _tabController.index == 0
//         ? _suggestedUserSearches
//         : _suggestedProblemSearches;

//     return ListView(
//       children: [
//         if (recents.isNotEmpty) ...[
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Recent Searches',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               TextButton(
//                 onPressed: () {
//                   setState(() {
//                     if (_tabController.index == 0) {
//                       _recentUserSearches.clear();
//                     } else {
//                       _recentProblemSearches.clear();
//                     }
//                   });
//                 },
//                 child: const Text(
//                   'Clear All',
//                   style: TextStyle(color: Colors.red),
//                 ),
//               ),
//             ],
//           ),
//           ...recents.map(
//             (item) => ListTile(
//               leading: const Icon(Icons.history),
//               title: Text(item['name']),
//               trailing: IconButton(
//                 icon: const Icon(Icons.close),
//                 onPressed: () {
//                   setState(() {
//                     recents.remove(item);
//                   });
//                 },
//               ),
//               onTap: () => _select(item),
//             ),
//           ),
//           const Divider(),
//         ],
//         const Text(
//           'Suggested Searches',
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//         ),
//         ...suggestions.map(
//           (item) => ListTile(
//             leading: const Icon(Icons.lightbulb_outline),
//             title: Text(item['name']),
//             onTap: () => _select(item),
//           ),
//         ),
//       ],
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:problemx/pages/profile_details/profile_details.dart';
import 'package:problemx/pages/profile_details/problem_details.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();

  final List<Map<String, dynamic>> _userProfiles = [
    {
      'name': 'Alice mavrin',
      'position': 'Software engineer',
      'company': 'Tcs pyt',
      'location': 'Hyderabad',
      'collaborations': '0',
      'posts': '6',
      'level': '2',
      'achievements': '0',
      'rewards': '0',
      'imageUrl':
          'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_960_720.png',
      'skills': ['Flutter', 'Firebase', 'UI Design'],
    },
  ];

  final List<Map<String, dynamic>> _problemStatements = [
    {
      'name': 'Smart Parking System',
      'statement':
          'A system to help users find parking using sensors and a mobile app. This system reduces congestion and saves fuel by providing real-time parking availability.',
      'skills': ['IoT', 'Sensors', 'App Dev'],
      'ideas': [
        'Use RFID or ultrasonic sensors to detect vacant slots',
        'Mobile app with real-time updates and navigation to available spots',
        'Predict parking trends using machine learning',
        'Payment integration for automated billing',
      ],
      'imageUrl': 'https://via.placeholder.com/150',
    },
    {
      'name': 'Food Waste Management',
      'statement':
          'A solution to track, reduce, and redistribute food waste from households, restaurants, and supermarkets. Aims to promote sustainability and reduce hunger.',
      'skills': ['ML', 'Data Analysis'],
      'ideas': [
        'AI to forecast food consumption and reduce over-purchasing',
        'Connect surplus food suppliers with NGOs via a matching algorithm',
        'Gamified app for households to track and reduce waste',
        'Real-time donation alerts to nearby NGOs or shelters',
      ],
      'imageUrl': 'https://via.placeholder.com/150',
    },
    {
      'name': 'Healthcare Chatbot',
      'statement':
          'An AI-based chatbot to assist patients with medical queries and direct them to the appropriate healthcare services. Available 24/7 for initial consultation.',
      'skills': ['AI', 'NLP'],
      'ideas': [
        'Symptom checker using AI with risk-level analysis',
        'Voice-enabled support for elderly and visually impaired users',
        'Chat-based prescription refill reminders and doctor scheduling',
        'Integration with wearable health devices for real-time alerts',
      ],
      'imageUrl': 'https://via.placeholder.com/150',
    },
  ];

  late final List<Map<String, dynamic>> _suggestedUserSearches;
  late final List<Map<String, dynamic>> _suggestedProblemSearches;

  late TabController _tabController;

  List<Map<String, dynamic>> _searchResults = [];
  List<Map<String, dynamic>> _recentUserSearches = [];
  List<Map<String, dynamic>> _recentProblemSearches = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    _suggestedUserSearches = _userProfiles
        .where((user) =>
            ['Alice mavrin', 'John Davis', 'Charlie Brown']
                .contains(user['name']))
        .toList();

    _suggestedProblemSearches = _problemStatements;
  }

  void _search(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchResults.clear();
      });
      return;
    }

    List<Map<String, dynamic>> source =
        _tabController.index == 0 ? _userProfiles : _problemStatements;

    List<Map<String, dynamic>> results = source
        .where((item) =>
            item['name'].toLowerCase().contains(query.toLowerCase()))
        .toList();

    setState(() {
      _searchResults = results;
    });
  }

  void _select(Map<String, dynamic> item) {
    if (_tabController.index == 0) {
      if (!_recentUserSearches.contains(item)) {
        _recentUserSearches.insert(0, item);
        if (_recentUserSearches.length > 5) {
          _recentUserSearches = _recentUserSearches.sublist(0, 5);
        }
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProfileDetails(user: item),
        ),
      );
    } else {
      if (!_recentProblemSearches.contains(item)) {
        _recentProblemSearches.insert(0, item);
        if (_recentProblemSearches.length > 5) {
          _recentProblemSearches = _recentProblemSearches.sublist(0, 5);
        }
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProblemDetails(problem: item),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final showRecents = _controller.text.isEmpty;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TabBar(
                controller: _tabController,
                onTap: (_) {
                  setState(() {
                    _controller.clear();
                    _searchResults.clear();
                  });
                },
                labelStyle:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                labelColor: Colors.black,
                tabs: const [
                  Tab(text: 'Users'),
                  Tab(text: 'Problem statements'),
                ],
              ),
              const SizedBox(height: 12),
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.search,
                        size: 40, color: Colors.blue),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Discover & Connect',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Find innovative problems to solve, cutting-edge technologies to explore, and brilliant minds to collaborate with.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: _tabController.index == 0
                      ? 'Search users...'
                      : 'Search problem statements...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _controller.clear();
                            _search('');
                          },
                        )
                      : null,
                ),
                onChanged: _search,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    showRecents ? _buildRecents() : _buildResults(),
                    showRecents ? _buildRecents() : _buildResults(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResults() {
    if (_searchResults.isEmpty) {
      return const Center(child: Text('No matches found.'));
    }

    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final item = _searchResults[index];
        final String imageUrl = item['imageUrl'] ??
            'https://cdn-icons-png.flaticon.com/512/3135/3135823.png';

        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(imageUrl),
          ),
          title: Text(item['name']),
          onTap: () => _select(item),
        );
      },
    );
  }

  Widget _buildRecents() {
    final recents = _tabController.index == 0
        ? _recentUserSearches
        : _recentProblemSearches;

    final suggestions = _tabController.index == 0
        ? _suggestedUserSearches
        : _suggestedProblemSearches;

    return ListView(
      children: [
        if (recents.isNotEmpty) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Searches',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    if (_tabController.index == 0) {
                      _recentUserSearches.clear();
                    } else {
                      _recentProblemSearches.clear();
                    }
                  });
                },
                child: const Text(
                  'Clear All',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
          ...recents.map(
            (item) => ListTile(
              leading: const Icon(Icons.history),
              title: Text(item['name']),
              trailing: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  setState(() {
                    recents.remove(item);
                  });
                },
              ),
              onTap: () => _select(item),
            ),
          ),
          const Divider(),
        ],
        const Text(
          'Suggested Searches',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        ...suggestions.map(
          (item) => ListTile(
            leading: const Icon(Icons.lightbulb_outline),
            title: Text(item['name']),
            onTap: () => _select(item),
          ),
        ),
      ],
    );
  }
}