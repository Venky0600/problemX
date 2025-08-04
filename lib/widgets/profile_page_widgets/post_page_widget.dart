import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:problemx/models/profile_models/posts_model.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:problemx/providers/user_provider.dart';
import 'dart:io';

import 'package:provider/provider.dart';

class PostPageWidget extends StatefulWidget {
  final UserModel user;
  const PostPageWidget({super.key, required this.user});

  @override
  State<PostPageWidget> createState() => _PostPageWidgetState();
}

class _PostPageWidgetState extends State<PostPageWidget> {
  List<PostsModel> posts = [];
  bool selectedChallenges = false;
  bool selectedCollabrations = false;

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      // debugPrint("Fetching posts for UID: ${widget.user.uid}");
      final snapshot =
          await FirebaseFirestore.instance
              .collection('posts')
              .where('userId', isEqualTo: widget.user.uid)
              .orderBy('timeStamp', descending: true)
              .get();

      // debugPrint("Found ${snapshot.docs.length} posts");

      setState(() {
        posts =
            snapshot.docs.map((doc) => PostsModel.fromMap(doc.data())).toList();
      });
    } catch (e) {
      debugPrint("Error fetching posts: $e");
    }
  }

  // ignore: unused_field
  File? _imageFile;
  String? imgUrl;
  bool isCollab = false;
  bool _isUploadingImage = false;

  final TextEditingController _problemStatementCtrl = TextEditingController();
  final TextEditingController _scenarioCtrl = TextEditingController();
  final TextEditingController _descriptionCtrl = TextEditingController();
  final TextEditingController _categoryCtrl = TextEditingController();
  final TextEditingController _tagsCtrl = TextEditingController();

  final List<String> _topicList = [
    "Education",
    "Technology",
    "Health Care",
    "Social Impact",
    "Agriculture",
    "IOT",
    "Others"
  ];

  void _resetForm() {
    _problemStatementCtrl.clear();
    _scenarioCtrl.clear();
    _descriptionCtrl.clear();
    _categoryCtrl.clear();
    _tagsCtrl.clear();
    _imageFile = null;
    isCollab = false;
  }

  String captialize(String s) {
    return s[0].toUpperCase() + s.substring(1).toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Text(
            "All Posts (${posts.length})",
            style: theme.textTheme.headlineMedium!.copyWith(fontSize: 16),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.blue.shade900],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextButton(
              style: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(Colors.white),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog.fullscreen(
                      child: StatefulBuilder(
                        builder: (context, setStateDialog) {
                          //to compress image filess
                          Future<File?> compressImage(File file) async {
                            final dir = await getTemporaryDirectory();
                            final targetPath = p.join(
                              dir.absolute.path,
                              'temp.jpg',
                            );

                            var result =
                                await FlutterImageCompress.compressAndGetFile(
                                  file.absolute.path,
                                  targetPath,
                                  quality: 70,
                                );

                            return result != null ? File(result.path) : null;
                          }

                          //uploads in cloudinary
                          Future<String?> uploadCloudinary(
                            File imageFile,
                          ) async {
                            String cloudName = 'dlwxxqsgg';
                            String uploadPreset = 'testing';

                            final url = Uri.parse(
                              'https://api.cloudinary.com/v1_1/$cloudName/image/upload',
                            );

                            final request =
                                http.MultipartRequest('POST', url)
                                  ..fields['upload_preset'] = uploadPreset
                                  ..files.add(
                                    await http.MultipartFile.fromPath(
                                      'file',
                                      imageFile.path,
                                    ),
                                  );

                            final response = await request.send();
                            final resData =
                                await response.stream.bytesToString();

                            if (response.statusCode == 200) {
                              final data = jsonDecode(resData);
                              return data['secure_url'];
                            } else {
                              debugPrint("Upload failed: $resData");
                              return null;
                            }
                          }

                          Future<void> pickImage() async {
                            final pickedFile = await ImagePicker().pickImage(
                              source: ImageSource.gallery,
                            );

                            if (pickedFile == null) return;

                            setStateDialog(() => _isUploadingImage = true);

                            File original = File(pickedFile.path);
                            File? compressed = await compressImage(original);

                            if (compressed == null) {
                              debugPrint("Compression failed");
                              setStateDialog(() => _isUploadingImage = false);
                              return;
                            }

                            final imageUrl = await uploadCloudinary(compressed);

                            setStateDialog(() {
                              _imageFile = compressed;
                              imgUrl = imageUrl;
                              _isUploadingImage = false;
                            });
                          }

                          return SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 12),
                                ListTile(
                                  title: Text(
                                    "Create New Problem Statement",
                                    style: theme.textTheme.headlineLarge,
                                  ),
                                  trailing: IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: Icon(Icons.close),
                                  ),
                                ),
                                SizedBox(height: 12),
                                customInputs(
                                  context,
                                  _problemStatementCtrl,
                                  "Problem Title *",
                                  "Clear, concise title describing the core problem",
                                  1,
                                ),
                                customInputs(
                                  context,
                                  _scenarioCtrl,
                                  "Current Scenario",
                                  "Describe the current situation and why it's problematic",
                                  4,
                                ),
                                customInputs(
                                  context,
                                  _descriptionCtrl,
                                  "Detailed Description *",
                                  "Provide comprehensive details about the problem, constraints, and desired outcomes",
                                  7,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      ElevatedButton.icon(
                                        onPressed: pickImage,
                                        icon: Icon(Icons.upload),
                                        label: Text(
                                          "Upload Image",
                                          style: theme.textTheme.bodyLarge,
                                        ),
                                      ),
                                      if (_isUploadingImage)
                                        Padding(
                                          padding: const EdgeInsets.all(12.0),
                                          child: Center(
                                            child: CircularProgressIndicator(),
                                          ),
                                        )
                                      else if (imgUrl != null)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 12,
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: Image.network(
                                              imgUrl!,
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                customInputs(
                                  context,
                                  _tagsCtrl,
                                  "Tags",
                                  "Ex: Education, Technology, ...",
                                  1,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text("Category *"),
                                      ),
                                      DropdownMenu(
                                        width: double.infinity,
                                        controller: _categoryCtrl,
                                        onSelected: (val) {
                                          if (val != null) {
                                            _categoryCtrl.text =
                                                _topicList[val];
                                          }
                                        },
                                        hintText: "Select Category",
                                        dropdownMenuEntries: List.generate(
                                          _topicList.length,
                                          (i) => DropdownMenuEntry(
                                            value: i,
                                            label: _topicList[i],
                                          ),
                                        ),
                                      ),

                                      Padding(
                                        padding: EdgeInsets.only(top: 24),
                                        child: CheckboxListTile(
                                          controlAffinity:
                                              ListTileControlAffinity.leading,
                                          title: Text(
                                            "Do You want Collabrators?",
                                            style: theme.textTheme.bodyLarge,
                                          ),
                                          value: isCollab,
                                          onChanged: (val) {
                                            setStateDialog(() {
                                              isCollab = val!;
                                            });
                                          },
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 16,
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(12),
                                                margin: EdgeInsets.all(12),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      colorScheme.primary,
                                                      colorScheme.secondary,
                                                    ],
                                                  ),
                                                ),
                                                child: TextButton(
                                                  onPressed: () async {
                                                    String problemStatement =
                                                        _problemStatementCtrl
                                                            .text
                                                            .trim();
                                                    String scenario =
                                                        _scenarioCtrl.text
                                                            .trim();
                                                    String description =
                                                        _descriptionCtrl.text
                                                            .trim();
                                                    String category =
                                                        _categoryCtrl.text
                                                            .trim();
                                                    bool collab = isCollab;

                                                    List<String> tags =
                                                        _tagsCtrl.text
                                                            .split(',')
                                                            .map(
                                                              (e) => e.trim(),
                                                            )
                                                            .where(
                                                              (e) =>
                                                                  e.isNotEmpty,
                                                            )
                                                            .toList();

                                                    if (problemStatement
                                                            .isEmpty ||
                                                        description.isEmpty ||
                                                        category.isEmpty) {
                                                      ScaffoldMessenger.of(
                                                        context,
                                                      ).showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            "Please fill all required fields.",
                                                          ),
                                                        ),
                                                      );
                                                      return;
                                                    }

                                                    showDialog(
                                                      context: context,
                                                      builder:
                                                          (context) => Center(
                                                            child:
                                                                CircularProgressIndicator(),
                                                          ),
                                                    );

                                                    try {
                                                      String postId =
                                                          DateTime.now()
                                                              .millisecondsSinceEpoch
                                                              .toString();
                                                      String url = imgUrl!;

                                                      final post = PostsModel(
                                                        userId: widget.user.uid,
                                                        postId: postId,
                                                        topic: category,
                                                        problemStatement:
                                                            problemStatement,
                                                        scenario: scenario,
                                                        description:
                                                            description,
                                                        imgUrl: url,
                                                        timeStamp:
                                                            DateTime.now(),
                                                        tags: tags,
                                                        isCollab: collab,
                                                      );

                                                      await FirebaseFirestore
                                                          .instance
                                                          .collection('posts')
                                                          .doc(postId)
                                                          .set(post.toMap());
                                                      Provider.of<UserProvider>(
                                                        context,
                                                        listen: false,
                                                      ).addPoints(20);
                                                      Navigator.pop(context);
                                                      Navigator.pop(context);
                                                      _resetForm();
                                                    } catch (e) {
                                                      Navigator.pop(context);
                                                      ScaffoldMessenger.of(
                                                        context,
                                                      ).showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            "Error: ${e.toString()}",
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                  child: Text(
                                                    "Publish",
                                                    style: theme
                                                        .textTheme
                                                        .bodyLarge!
                                                        .copyWith(
                                                          color: Colors.white,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            //cancel button
                                            Expanded(
                                              child: Container(
                                                padding: EdgeInsets.all(12),
                                                margin: EdgeInsets.all(12),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: Colors.grey,
                                                    width: 1,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  color: theme.canvasColor,
                                                ),
                                                child: TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                    _resetForm();
                                                  },
                                                  child: Text(
                                                    "Cancel",
                                                    style:
                                                        theme
                                                            .textTheme
                                                            .bodyLarge,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add),
                  SizedBox(width: 12),
                  Text(
                    "New Post",
                    style: theme.textTheme.bodyLarge!.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 12),
        //posts
        Visibility(
          visible: posts.isNotEmpty,
          replacement: Center(
            child: Text(
              "No posts yet",
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          child: ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return _buildPostCard(post, widget.user);
            },
          ),
        ),
      ],
    );
  }

  //timeStamp function
  String _timeStamp(DateTime timeStamp) {
    final now = DateTime.now();
    final difference = now.difference(timeStamp);
    if (difference.inMinutes < 60) {
      return "${difference.inMinutes} min ago";
    } else if (difference.inHours < 24) {
      return "${difference.inHours} hrs ago";
    }
    return "${difference.inDays} days ago";
  }

  //post widgets
  Widget _buildPostCard(PostsModel post, UserModel user) {
    return Container(
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundImage:
                        user.profileImgUrl.isEmpty
                            ? NetworkImage(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSufblmwbitnOroirqrgZmvravDqs-iGCwjbQ&s",
                            )
                            : NetworkImage(user.profileImgUrl),
                  ),
                  title: Text(
                    user.name.length <= 15
                        ? captialize(user.name)
                        : captialize(user.name.trim().split(" ").first),
                    style: Theme.of(
                      context,
                    ).textTheme.headlineMedium!.copyWith(fontSize: 16),
                  ),
                  subtitle: Text(
                    "• ${_timeStamp(post.timeStamp)}",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  trailing: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withAlpha(25),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      post.topic,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),
              //more button for delete and post
              IconButton(
                onPressed: () async {
                  Future<void> deletePost(String postId) async {
                    try {
                      await FirebaseFirestore.instance
                          .collection('posts')
                          .doc(postId)
                          .delete();
                    } catch (e) {
                      debugPrint('Error deleting post: $e');
                    }
                  }

                  showDialog(
                    context: context,
                    builder: (context) {
                      return Dialog(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Card(
                                child: ListTile(
                                  title: TextButton(
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder:
                                            (ctx) => AlertDialog(
                                              title: Text("Delete Post"),
                                              content: Text(
                                                "Are you sure you want to delete this post?",
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.of(
                                                      ctx,
                                                    ).pop(false);
                                                    Navigator.of(ctx).pop(true);
                                                  },
                                                  child: Text("Cancel"),
                                                ),
                                                TextButton(
                                                  onPressed: () async {
                                                    await deletePost(
                                                      post.postId,
                                                    );
                                                    Navigator.of(ctx).pop(true);
                                                    Navigator.of(ctx).pop(true);
                                                  },
                                                  child: Text(
                                                    "Delete",
                                                    style: TextStyle(
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                      );
                                    },
                                    child: Text("Delete Post"),
                                  ),
                                ),
                              ),
                              Card(
                                child: ListTile(
                                  title: TextButton(
                                    onPressed: () {},
                                    child: Text("Edit"),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                icon: Icon(Icons.more_vert, size: 16),
              ),
            ],
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.problemStatement,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                if (post.scenario.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      post.scenario,
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    post.description,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
                if (post.imgUrl.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(post.imgUrl, fit: BoxFit.cover),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Wrap(
              spacing: 8,
              children:
                  (post.tags ?? [])
                      .map(
                        (tag) => Chip(
                          color: WidgetStatePropertyAll(Colors.grey.shade200),
                          side: BorderSide.none,
                          label: Text(
                            tag,
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium!.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),
          Divider(color: Colors.grey.shade300, indent: 8, endIndent: 8),

          ListTile(
            title: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Consumer<UserProvider>(
                    builder: (context, userProvider, _) {
                      if (!userProvider.isInitialized) {
                        return CircularProgressIndicator(); // or any loading state
                      }

                      final isLiked = userProvider.user!.likedPostIds.contains(
                        post.postId,
                      );
                      return GestureDetector(
                        onTap: () async {
                          final userProvider = Provider.of<UserProvider>(
                            context,
                            listen: false,
                          );

                          final currentUserId = userProvider.user!.uid;
                          final isLiked = userProvider.user!.likedPostIds
                              .contains(post.postId);

                          final postRef = FirebaseFirestore.instance
                              .collection('posts')
                              .doc(post.postId);
                          final userRef = FirebaseFirestore.instance
                              .collection('user')
                              .doc(currentUserId);

                          setState(() {
                            post.likeCount += isLiked ? -1 : 1;
                            userProvider.toggleLike(post.postId);
                          });

                          await postRef.update({
                            'likeCount':
                                isLiked
                                    ? FieldValue.increment(-1)
                                    : FieldValue.increment(1),
                            'likedBy':
                                isLiked
                                    ? FieldValue.arrayRemove([currentUserId])
                                    : FieldValue.arrayUnion([currentUserId]),
                          });

                          await userRef.update({
                            'likedPostIds':
                                isLiked
                                    ? FieldValue.arrayRemove([post.postId])
                                    : FieldValue.arrayUnion([post.postId]),
                          });
                        },
                        child: SvgPicture.asset(
                          isLiked
                              ? "assets/profile_page_icons/liked.svg"
                              : "assets/profile_page_icons/like.svg",
                          width: 25,
                          colorFilter: ColorFilter.mode(
                            isLiked
                                ? Theme.of(context).colorScheme.secondary
                                : Colors.grey,
                            BlendMode.srcIn,
                          ),
                        ),
                      );
                    },
                  ),

                  SizedBox(width: 8),
                  Text(post.likeCount.toString()),
                  SizedBox(width: 12),
                  SvgPicture.asset(
                    "assets/profile_page_icons/comment.svg",
                    width: 25,
                    colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),
                  ),
                  SizedBox(width: 8),
                  Text(post.commentCount.toString()),
                  SizedBox(width: 12),

                  SvgPicture.asset(
                    "assets/profile_page_icons/share.svg",
                    width: 32,
                    colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),
                  ),
                  SizedBox(width: 12),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedChallenges = !selectedChallenges;
                      });
                    },
                    child: Chip(
                      side: BorderSide(style: BorderStyle.none),
                      color: WidgetStatePropertyAll(
                        Theme.of(context).colorScheme.primary.withOpacity(0.5),
                      ),
                      label: Text(
                        selectedChallenges
                            ? post.challengeCount.toString()
                            : "Challenges",
                      ),
                    ),
                  ),

                  SizedBox(width: 12),

                  if (isCollab)
                     GestureDetector(
                       onTap: () {
                        setState(() {
                          selectedCollabrations = !selectedCollabrations;
                        });
                      },
                      child: Chip(
                        side: BorderSide(style: BorderStyle.none),
                        color: WidgetStatePropertyAll(
                          Theme.of(
                            context,
                          ).colorScheme.secondary.withOpacity(0.5),
                        ),
                        label: Text(
                          selectedCollabrations
                              ? post.collabrationsCount.toString()
                              : "Collabrations",
                        ),
                      ),
                    ),
                ],
              ),
            ),
            trailing: SvgPicture.asset(
              "assets/profile_page_icons/save.svg",
              width: 35,
              colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),
            ),
          ),
        ],
      ),
    );
  }
}

Widget customInputs(
  BuildContext context,
  TextEditingController ctrl,
  String heading,
  String hintText,
  int maxLines,
) {
  return Padding(
    padding: EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(heading, style: Theme.of(context).textTheme.bodyLarge),
        TextField(
          controller: ctrl,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: Theme.of(
              context,
            ).textTheme.labelLarge!.copyWith(color: Colors.grey),
            border: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    ),
  );
}
