import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:problemx/models/home_post_model.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;

List<PostsModel> mockPosts = [];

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
Set<String> _challengedPostIds = {};

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoading = false;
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
    fetchPosts();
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
          (a, b) => b.timeStamp.compareTo(b.timeStamp),
        );
        break;
    }

    setState(() {
      _displayPosts = filteredAndSortedPosts;
    });
  }

  Future<void> fetchPosts() async {
    try {
      final user = Provider.of<UserProvider>(context, listen: false).user;
      if (user == null) {
        _showSnack("Please sign in to view posts");
        return;
      }
      final snapshot =
          await FirebaseFirestore.instance
              .collection('posts')
              .where('userId', isNotEqualTo: user.uid)
              .get();

      setState(() {
        mockPosts =
            snapshot.docs.map((doc) => PostsModel.fromMap(doc.data())).toList();
        _applyFiltersAndSorting();
      });
    } catch (e) {
      debugPrint("Error fetching posts: $e");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading && _displayPosts.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: PageStorage(
          bucket: PageStorageBucket(),
          child: RefreshIndicator(
            onRefresh: () async {
              setState(() => _isLoading = true);
              await fetchPosts();
              setState(() => _isLoading = false);
            },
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
      ),
    );
  }

  Widget _buildDescription() {
    return const Text(
      'Discover complex problems that need innovative solutions. Vote, challenge, and collaborate with experts worldwide.',
      style: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.w300,
        color: Colors.black,
        height: 1.5,
      ),
    );
  }

  Widget _buildFilterButtons() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children:
            categories.map((category) {
              bool isSelected = _selectedCategory == category;
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  selectedColor: Colors.indigo[600],
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey[800],
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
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
                  },
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }

  Widget _buildSortingOptions() {
    return SizedBox(
      height: 48, 
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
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

                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: GestureDetector(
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
                          color:
                              isSelected
                                  ? Colors.indigo[600]
                                  : Colors.grey[600],
                          size: 20.0,
                        ),
                        const SizedBox(width: 6.0),
                        Text(
                          option,
                          style: TextStyle(
                            fontSize: 15.0,
                            color:
                                isSelected
                                    ? Colors.indigo[800]
                                    : Colors.grey[700],
                            fontWeight:
                                isSelected
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                          ),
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

  Widget _buildChallengeCard(PostsModel post, String currentVoteStatus) {
    return FutureBuilder<DocumentSnapshot>(
      future:
          FirebaseFirestore.instance.collection('user').doc(post.userId).get(),
      builder: (context, snapshot) {
        String username = 'Unknown User';
        String avatarLetter = 'U';

        if (snapshot.connectionState == ConnectionState.done &&
            snapshot.hasData &&
            snapshot.data!.exists) {
          final userData = snapshot.data!.data() as Map<String, dynamic>;
          username = userData['name'] ?? 'No Name';
          avatarLetter =
              username.isNotEmpty
                  ? username.substring(0, 1).toUpperCase()
                  : 'N';
        }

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
                      avatarLetter,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          username,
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
                    child: Text(
                      post.topic,
                      style: const TextStyle(fontSize: 12),
                    ),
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

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Vote Buttons
                  _buildVoteButtons(
                    post.postId,
                    post.likeCount,
                    post.dislikeCount,
                    currentVoteStatus,
                  ),

                  // Comment Button
                  _buildActionButton(
                    icon: Icons.comment_outlined,
                    label: '${post.commentCount}',
                    onTap: () => _showCommentsBottomSheet(context, post.userId),
                  ),

                  // Challenge Button
                  _buildActionButton(
                    icon:
                        _challengedPostIds.contains(post.postId)
                            ? Icons.shield
                            : Icons.shield_outlined,
                    label: '${post.challengeCount}',
                    color: Colors.deepPurple,
                    onTap: () {
                      setState(() {
                        if (_challengedPostIds.contains(post.postId)) {
                          _challengedPostIds.remove(post.postId);
                          post.challengeCount -= 1;
                          _showSnack('Challenge removed');
                        } else {
                          _challengedPostIds.add(post.postId);
                          post.challengeCount += 1;
                          _showSnack('You challenged ${post.userId}');
                        }
                      });
                    },
                  ),

                  // Collaborate Button
                  _buildActionButton(
                    icon: Icons.group_outlined,
                    label: '${post.collabrationsCount}',
                    color: Colors.blue,
                    onTap: () => _showCollabDialog(post.userId),
                  ),
                ],
              ),
            ],
          ),
        );
      },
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

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = Colors.grey,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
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
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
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
