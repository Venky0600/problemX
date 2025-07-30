import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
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
  File? _imageFile;
  bool isCollab = false;

  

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
    "IOT",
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
  String captialize(String s){
  return s[0].toUpperCase() + s.substring(1);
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
                          Future<void> pickImage() async {
                            final pickedFile = await ImagePicker().pickImage(
                              source: ImageSource.gallery,
                              maxHeight: 800,
                              maxWidth: 400,
                            );

                            if (pickedFile != null) {
                              setState(() {
                                _imageFile = File(pickedFile.path);
                              });
                              setStateDialog(() {});
                            }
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
                                      if (_imageFile != null)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 12,
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: Image.file(_imageFile!),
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
                                                  onPressed: () {
                                                    String problemStatement =
                                                        _problemStatementCtrl
                                                            .text
                                                            .trim();
                                                    String scenario =
                                                        _scenarioCtrl.text
                                                            .trim();
                                                    String description =
                                                        _descriptionCtrl.text.trim();
                                                    String category =
                                                        _categoryCtrl.text
                                                            .trim();
                                                    bool collab = isCollab;

                                                    File? image = _imageFile;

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

                                                    setState(() {
                                                      posts.add(
                                                        PostsModel(
                                                          topic: category,
                                                          problemStatement:
                                                              problemStatement,
                                                          scenario: scenario,
                                                          description:
                                                              description,
                                                          imgUrl:
                                                              image != null
                                                                  ? image.path
                                                                  : "",
                                                          timeStamp:
                                                              DateTime.now(),
                                                          tags: tags,
                                                          isCollab: collab,
                                                        ),
                                                      );
                                                      Navigator.pop(context);
                                                      _resetForm();
                                                      Provider.of<UserProvider>(context, listen: false).addPoints(10);
                                                      //debugPrint(widget.user.points.toString());
                                                      
                                                    });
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
          replacement: Center(child: Text("No posts yet", style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Theme.of(context).colorScheme.onSurface ),)),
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
    }
    else if (difference.inHours <24) {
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
                    backgroundImage: user.profileImgUrl.isEmpty? NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSufblmwbitnOroirqrgZmvravDqs-iGCwjbQ&s") :NetworkImage(user.profileImgUrl),
                  ),
                  title: Text(
                    user.name.length <= 15 ?
                    user.name : user.name.trim().split(" ").first,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 16),
                  ),
                  subtitle: Text(
                    "• ${_timeStamp(post.timeStamp)}",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.onSurface),
                  ),
                  trailing: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.lightBlue.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      post.topic,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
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
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),
                if (post.scenario.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      post.scenario,
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(color: Theme.of(context).colorScheme.onSurface),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    post.description,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.onSurface),
                  ),
                ),
                if (post.imgUrl.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(post.imgUrl),
                        height: 200,
                        width: MediaQuery.sizeOf(context).width * 0.9,
                        fit: BoxFit.cover,
                      ),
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
                  Visibility(
                    visible: false,
                    replacement: SvgPicture.asset(
                      "assets/profile_page_icons/like.svg",
                      width: 25,
                      colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),
                    ),
                    child: SvgPicture.asset(
                      "assets/profile_page_icons/liked.svg",
                      width: 25,
                      colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),
                    ),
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
                  //collabrate button
                  Visibility(
                    visible: post.isCollab,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Collabrate",
                          style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  //challenge button
                  SizedBox(width: 12),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "Challenge",
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          
                        ),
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
