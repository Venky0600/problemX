// lib/pages/home_screen.dart
import 'package:flutter/material.dart';
import 'package:problemx/models/home_post_model.dart';
import 'package:problemx/screens/chat_notify/message_page.dart';
import 'package:problemx/screens/chat_notify/notify_screen.dart';
import 'package:timeago/timeago.dart' as timeago;

// Mock data with empty imgUrl to allow user to add their own
final List<PostsModel> mockPosts = [
  PostsModel(
    userId: 'user_alice_123',
    postId: 'post1',
    topic: 'Tech',
    problemStatement: 'Optimizing energy consumption in smart homes using AI.',
    scenario:
        'The current system is inefficient and requires significant manual input.',
    description:
        'Looking for collaborators on a project to develop an AI-powered system that learns household energy usage patterns and automatically adjusts settings to reduce waste. This requires expertise in machine learning, IoT, and embedded systems.',
    imgUrl:
        'https://img.pikbest.com/origin/09/29/47/022pIkbEsTcBx.png!bwr800', // Image URL removed
    timeStamp: DateTime.now().subtract(const Duration(hours: 2)),
    isCollab: true,
    tags: ['AI', 'Smart Homes', 'Energy Efficiency'],
    likeCount: 250,
    dislikeCount: 10,
    commentCount: 45,
    challengeCount: 12,
    collabrationsCount: 8,
    views: 1200,
  ),
  PostsModel(
    userId: 'user_bob_456',
    postId: 'post2',
    topic: 'Environment',
    problemStatement:
        'Innovative solutions for plastic waste recycling in urban areas.',
    scenario:
        'Traditional recycling methods are often costly and have low adoption rates in dense urban environments.',
    description:
        'Seeking scalable models for plastic waste recycling that can be implemented in urban settings. Focus is on community-based solutions, advanced material sorting, and partnerships with local governments.',
    imgUrl:
        'https://media.licdn.com/dms/image/v2/D5612AQHyTjhebwqZyQ/article-cover_image-shrink_600_2000/article-cover_image-shrink_600_2000/0/1673928440202?e=2147483647&v=beta&t=SlImFjJVIFgVAt9_SnrEVEZo-gPXzsOHQJ9xf0a1zfw',
    // Image URL removed
    timeStamp: DateTime.now().subtract(const Duration(hours: 5)),
    isCollab: true,
    tags: ['Recycling', 'Urban', 'Sustainability'],
    likeCount: 180,
    dislikeCount: 5,
    commentCount: 30,
    challengeCount: 8,
    collabrationsCount: 5,
    views: 850,
  ),
  PostsModel(
    userId: 'user_carol_789',
    postId: 'post3',
    topic: 'Healthcare',
    problemStatement:
        'Lack of accessible mental health support for rural communities.',
    scenario:
        'Geographical barriers and a shortage of mental health professionals make it difficult for rural populations to receive care.',
    description:
        'Looking for ideas for telemedicine solutions that can provide affordable and private mental health services to underserved rural areas. We are open to technology-based platforms, community partnerships, and policy-level changes.',
    imgUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7tnc8qjyt9Sqr9Mjgn77qrQ9h_DKTdsCPTg&s', // Image URL removed
    timeStamp: DateTime.now().subtract(const Duration(days: 1)),
    isCollab: false,
    tags: ['Healthcare', 'Telemedicine', 'Rural'],
    likeCount: 300,
    dislikeCount: 15,
    commentCount: 60,
    challengeCount: 15,
    collabrationsCount: 10,
    views: 1500,
  ),
  PostsModel(
    userId: 'user_david_101',
    postId: 'post4',
    topic: 'Education',
    problemStatement:
        'Leveraging AR/VR to make online learning more engaging for K-12 students.',
    scenario:
        'Online learning platforms often struggle to keep students engaged, leading to a decline in learning outcomes.',
    description:
        'We need creative ways to use augmented and virtual reality to create interactive and immersive educational experiences for children in K-12. This could involve virtual labs, historical reconstructions, or interactive storytelling.',
    imgUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQibeSIHzrXUV7nKofyJb_dgEKcLuuUrmQ8Cg&s',

    // Image URL removed
    timeStamp: DateTime.now().subtract(const Duration(days: 2)),
    isCollab: true,
    tags: ['Education', 'AR/VR', 'Online Learning'],
    likeCount: 120,
    dislikeCount: 3,
    commentCount: 20,
    challengeCount: 5,
    collabrationsCount: 3,
    views: 950,
  ),
  PostsModel(
    userId: 'user_eve_202',
    postId: 'post5',
    topic: 'Environment',
    problemStatement:
        'Sustainable urban farming initiatives to combat food deserts in large cities.',
    scenario:
        'Many urban areas lack access to fresh, affordable produce, leading to poor health outcomes for residents.',
    description:
        'Brainstorming session for sustainable urban farming initiatives. We are looking for ideas on vertical farming, community gardens, and rooftop greenhouses that can be implemented in dense urban environments to improve food security.',
    imgUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7tnc8qjyt9Sqr9Mjgn77qrQ9h_DKTdsCPTg&s', // Image URL removed
    timeStamp: DateTime.now().subtract(const Duration(days: 3)),
    isCollab: false,
    tags: ['Urban', 'Farming', 'Sustainability'],
    likeCount: 90,
    dislikeCount: 2,
    commentCount: 15,
    challengeCount: 4,
    collabrationsCount: 2,
    views: 700,
  ),
];

final List<String> categories = [
  'All',
  'Healthcare',
  'Education',
  'Environment',
  'Tech',
];
final List<String> sortOptions = [
  'Most Recent',
  'Most Popular',
  'Most Collaborated',
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'All';
  String _selectedSort = 'Most Recent';
  List<PostsModel> _displayPosts = [];
  final Map<String, String> _voteStatus = {};
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _displayPosts = List.from(mockPosts);
    for (var post in mockPosts) {
      _voteStatus[post.postId] = '';
    }
    _applyFiltersAndSorting();
  }

  void _applyFiltersAndSorting() {
    List<PostsModel> filteredAndSortedPosts = List.from(mockPosts);

    if (_selectedCategory != 'All') {
      filteredAndSortedPosts =
          filteredAndSortedPosts
              .where((post) => post.topic == _selectedCategory)
              .toList();
    }

    switch (_selectedSort) {
      case 'Most Popular':
        filteredAndSortedPosts.sort(
          (a, b) => b.likeCount.compareTo(a.likeCount),
        );
        break;
      case 'Most Collaborated':
        filteredAndSortedPosts.sort(
          (a, b) => b.collabrationsCount.compareTo(a.collabrationsCount),
        );
        break;
      case 'Most Recent':
        filteredAndSortedPosts.sort(
          (a, b) => b.timeStamp.compareTo(a.timeStamp),
        );
        break;
    }

    setState(() {
      _displayPosts = filteredAndSortedPosts;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: PageStorage(
          bucket: PageStorageBucket(),
          child: ListView(
            key: const PageStorageKey<String>('HomeScreenScrollPosition'),
            controller: _scrollController,
            padding: const EdgeInsets.all(12),
            children: [
              Column(),
              const SizedBox(height: 12),
              _buildDescription(),
              const SizedBox(height: 12),
              _buildFilterButtons(),
              const SizedBox(height: 16),
              _buildSortingOptions(),
              const SizedBox(height: 16),
              ..._displayPosts.map((post) {
                String vote = _voteStatus[post.postId] ?? '';
                return _buildChallengeCard(post, vote);
              }),
              if (_displayPosts.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24.0),
                  child: Center(
                    child: Text(
                      'No challenges found for the selected filters.\nTry adjusting your category or sort options!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                ),
              const SizedBox(height: 24.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDescription() {
    return const Text(
      'Discover complex problems that need innovative solutions. Vote, challenge, and collaborate with experts worldwide.',
      style: TextStyle(fontSize: 16.0, color: Colors.black54, height: 1.5),
    );
  }

  Widget _buildFilterButtons() {
    return Wrap(
      spacing: 12.0,
      runSpacing: 12.0,
      children:
          categories.map((category) {
            bool isSelected = _selectedCategory == category;
            return ChoiceChip(
              label: Text(category),
              selected: isSelected,
              selectedColor: Colors.indigo[600],
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[800],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
              backgroundColor: Colors.grey[200],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = category;
                  _applyFiltersAndSorting();
                });
                _showSnack('Filter "$category" selected!');
              },
              avatar:
                  isSelected
                      ? const Icon(Icons.check, color: Colors.white, size: 16.0)
                      : null,
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
            );
          }).toList(),
    );
  }

  Widget _buildSortingOptions() {
    return Wrap(
      spacing: 20.0,
      runSpacing: 10.0,
      children:
          sortOptions.map((option) {
            bool isSelected = _selectedSort == option;
            IconData iconData;
            switch (option) {
              case 'Most Recent':
                iconData = Icons.access_time;
                break;
              case 'Most Popular':
                iconData = Icons.bar_chart;
                break;
              case 'Most Collaborated':
                iconData = Icons.people_outline;
                break;
              default:
                iconData = Icons.sort;
            }

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedSort = option;
                  _applyFiltersAndSorting();
                });
                _showSnack('Sorting by "$option"');
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    iconData,
                    color: isSelected ? Colors.indigo[600] : Colors.grey[600],
                    size: 20.0,
                  ),
                  const SizedBox(width: 6.0),
                  Text(
                    option,
                    style: TextStyle(
                      fontSize: 15.0,
                      color: isSelected ? Colors.indigo[800] : Colors.grey[700],
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
    );
  }

  Widget _buildChallengeCard(PostsModel post, String currentVoteStatus) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueAccent),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey,
                child: Text(
                  post.userId.substring(0, 1),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.userId,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      post.problemStatement,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(post.topic, style: const TextStyle(fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (post.tags != null && post.tags!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children:
                    post.tags!.map((tag) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.purple,
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ),
          Text(
            post.description,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 10),
          Text(
            'Scenario: ${post.scenario}',
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 10),
          _buildPostImage(post.imgUrl),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                timeago.format(post.timeStamp),
                style: const TextStyle(fontSize: 12, color: Colors.black87),
              ),
              const SizedBox(width: 10),
              Text(
                '${post.views} views',
                style: const TextStyle(fontSize: 12, color: Colors.black87),
              ),
              const SizedBox(width: 10),
              if (post.isCollab)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'Open for Collab',
                    style: TextStyle(color: Colors.green, fontSize: 12),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: [
              _buildVoteButtons(
                post.postId,
                post.likeCount,
                post.dislikeCount,
                currentVoteStatus,
              ),
              _buildActionButtons(post),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPostImage(String imgUrl) {
    if (imgUrl.isEmpty) return const SizedBox.shrink();
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        imgUrl,
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return SizedBox(
            height: 200,
            width: double.infinity,
            child: Center(
              child: CircularProgressIndicator(
                value:
                    loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          debugPrint('Error loading image from $imgUrl: $error');
          return Container(
            height: 200,
            width: double.infinity,
            color: Colors.grey[200],
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.broken_image, color: Colors.grey, size: 50),
                  SizedBox(height: 8),
                  Text(
                    'Image failed to load. Check network connection or URL.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildVoteButtons(
    String postId,
    int likeCount,
    int dislikeCount,
    String currentVoteStatus,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _voteButton(
          icon: Icons.arrow_upward,
          count: likeCount,
          color: Colors.green,
          selected: currentVoteStatus == 'up',
          onTap: () {
            setState(() {
              if (currentVoteStatus == 'up') {
                _voteStatus[postId] = '';
                mockPosts.firstWhere((p) => p.postId == postId).likeCount -= 1;
              } else {
                if (currentVoteStatus == 'down') {
                  mockPosts
                      .firstWhere((p) => p.postId == postId)
                      .dislikeCount -= 1;
                }
                _voteStatus[postId] = 'up';
                mockPosts.firstWhere((p) => p.postId == postId).likeCount += 1;
              }
            });
          },
        ),
        const SizedBox(width: 8),
        _voteButton(
          icon: Icons.arrow_downward,
          count: dislikeCount,
          color: Colors.red,
          selected: currentVoteStatus == 'down',
          onTap: () {
            setState(() {
              if (currentVoteStatus == 'down') {
                _voteStatus[postId] = '';
                mockPosts.firstWhere((p) => p.postId == postId).dislikeCount -=
                    1;
              } else {
                if (currentVoteStatus == 'up') {
                  mockPosts.firstWhere((p) => p.postId == postId).likeCount -=
                      1;
                }
                _voteStatus[postId] = 'down';
                mockPosts.firstWhere((p) => p.postId == postId).dislikeCount +=
                    1;
              }
            });
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons(PostsModel post) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: [
        TextButton.icon(
          onPressed: () => _showCommentsBottomSheet(context, post.userId),
          icon: const Icon(Icons.comment, size: 16),
          label: Text('${post.commentCount}'),
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
        TextButton.icon(
          onPressed: () {
            setState(() {
              post.challengeCount += 1;
            });
            _showSnack('You challenged ${post.userId}');
          },
          icon: const Icon(
            Icons.shield_outlined,
            size: 16,
            color: Colors.deepPurple,
          ),
          label: Text(
            '${post.challengeCount}',
            style: const TextStyle(color: Colors.deepPurple),
          ),
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
        TextButton.icon(
          onPressed: () => _showCollabDialog(post.userId),
          icon: const Icon(Icons.group, size: 16, color: Colors.blue),
          label: Text(
            '${post.collabrationsCount}',
            style: const TextStyle(color: Colors.blue),
          ),
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      ],
    );
  }

  Widget _voteButton({
    required IconData icon,
    required int count,
    required Color color,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        decoration: BoxDecoration(
          color: selected ? color : Colors.grey.shade100,
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: selected ? Colors.white : color),
            const SizedBox(width: 4),
            Text(
              '$count',
              style: TextStyle(
                color: selected ? Colors.white : color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCommentsBottomSheet(BuildContext context, String name) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder:
          (context) => Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 16,
              right: 16,
              top: 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Comments on $name's Challenge",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 12),
                const TextField(
                  decoration: InputDecoration(
                    hintText: 'Write a comment...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _showSnack("Comment submitted");
                  },
                  icon: const Icon(Icons.send),
                  label: const Text("Post Comment"),
                ),
              ],
            ),
          ),
    );
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _showCollabDialog(String name) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Collaborate with $name?'),
            content: const Text('Do you want to send a collaboration request?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showSnack("Request sent to $name");
                },
                child: const Text("Send Request"),
              ),
            ],
          ),
    );
  }
}
