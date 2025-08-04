import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:like_button/like_button.dart';



class Widgets extends StatefulWidget {
  final String  userimage;
  final String username;
  final String usercourse;
  
  final String stmhead;
  final String stmdescription;

  final int userpoints;
  final String stmlevel;
 
  
  
  const Widgets({
    super.key,
        required this.userimage,
        required this.username,
        required this.usercourse,
        required this.stmhead,
        required this.stmdescription,
        required this.userpoints,
        required this.stmlevel,
  });

  @override
  State<Widgets> createState() => _WidgetsState();
}

class _WidgetsState extends State<Widgets> {
  bool isliked = false;
  int likecount = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return Dialog.fullscreen(
              
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints){
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                icon: SvgPicture.asset(
                                  "assets/challange/icons/cross.svg",
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                widget.stmhead,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 30,
                                    backgroundImage: NetworkImage(widget.userimage),
                                  ),
                        
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      // width: 300,
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                        
                                        // boxShadow: [BoxShadow(color: Colors.grey,blurRadius: 2,spreadRadius: 2)],
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            widget.username,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                          Text(
                                            widget.usercourse,
                                            style: TextStyle(
                                              color: Colors.blueGrey,
                                              fontSize: 15,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 5),
                            Container(
                              height: 250,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: SingleChildScrollView(
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Text(
                                    widget.stmdescription,
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 14,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                        
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: TextFormField(
                                maxLines: 5,
                                decoration: InputDecoration(
                                  fillColor: Colors.grey,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  hintText: "Post Your Answer",
                                  label: Row(
                                    children: [
                                      SizedBox(
                                        height: 30,
                                        width: 30,
                                        child: SvgPicture.asset(
                                          "assets/challange/icons/Answerpost.svg",
                                        ),
                                      ),
                                      Text(
                                        "Answer..",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 15),
                            Padding(
                              padding: const EdgeInsets.only(left: 10, right: 10),
                              child: Align(
                                alignment: Alignment.bottomLeft,
                                child: SizedBox(
                                  height: 40,
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    child: Text(
                                      "Post Answer",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: SizedBox(
                                height: 30,
                                width: 100,
                                child: ElevatedButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: Text("Close"),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
          }),
              ) ,
            );
          },
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          height: 370,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(color: Colors.grey, spreadRadius: 2, blurRadius: 2),
            ],
          ),
          child: Column(
            children: [
              //Profile details Container//
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  // boxShadow: [BoxShadow(color:Colors.grey,blurRadius: 2,spreadRadius: 2)]
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(widget.userimage,scale: 10),
                            
                          ),
                          SizedBox(width: 20),

                          Container(
                            // width: 300,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),

                              // boxShadow: [BoxShadow(color: Colors.grey,blurRadius: 2,spreadRadius: 2)],
                            ),
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    widget.username,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    widget.usercourse,
                                    style: TextStyle(
                                      color: Colors.blueGrey,
                                      fontSize: 15,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: Container(
                            height: 20,
                            // width: 90,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: Colors.amberAccent,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white,
                                  blurRadius: 2,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(Icons.star_border),
                                // IconButton(
                                //   onPressed: () {},
                                //   icon: Icon(Icons.star_border, size: 15),
                                // ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    ("${widget.userpoints}Points"),
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 10,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 10),

                        Container(
                          height: 20,
                          // width: 90,
                          decoration: BoxDecoration(
                            color: Colors.lightGreen,
                            borderRadius: BorderRadius.circular(40),
                            // boxShadow: [BoxShadow(color: Colors.white,blurRadius: 2,spreadRadius: 2)]
                          ),
                          child: Center(
                            child: Text(
                              widget.stmlevel,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              //Problem Statement Container//
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),

                      // boxShadow: [BoxShadow(color: Colors.grey,blurRadius: 2,spreadRadius: 2)]
                    ),
                    child: SingleChildScrollView(
                      physics: NeverScrollableScrollPhysics(),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              widget.stmhead,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              widget.stmdescription,
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 14,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              //Likes and dislikes icons Container//
              Padding(
                padding: const EdgeInsets.all(3.0),
                child: Container(
                  // height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    // boxShadow: [BoxShadow(color: Colors.grey,spreadRadius: 2,blurRadius: 2)]
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 10),
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: LikeButton(
                          size: 25,
                          countPostion: CountPostion.right,
                          // countBuilder:
                          //     (int? count, bool isliked, String likecount) {
                          //       return Text(
                          //         likecount,
                          //         style: TextStyle(
                          //           fontSize: 12,
                          //           color: isliked ? Colors.red : Colors.black,
                          //         ),
                          //       );
                          //     },
                          // likeCount: likecount,
                          likeBuilder: (isTapped) {
                            likecount = 1;
                            return SvgPicture.asset(
                              "assets/challange/icons/likecolor.svg",
                              color: isTapped ? Colors.blueAccent : Colors.grey,
                            );
                          },
                          // likeBuilder: (istapped){
                          //   return Icon(Icons.);

                          // },
                        ),
                      ),
                      SizedBox(width: 20),
                      Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: LikeButton(
                          size: 25,
                          countPostion: CountPostion.right,

                          likeBuilder: (isTapped) {
                            return SvgPicture.asset(
                              "assets/challange/icons/dislike.svg",
                              color: isTapped ? Colors.red : Colors.grey,
                            );
                          },

                          // likeBuilder: (istapped){
                          //   return Icon(Icons.);

                          // },
                        ),
                      ),
                      SizedBox(width: 20),
                      IconButton(
                        onPressed: () {},
                        icon: SizedBox(
                          height: 24,
                          width: 24,
                          child: SvgPicture.asset(
                            "assets/challange/icons/comment.svg",
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      IconButton(
                        onPressed: () {},
                        icon: SizedBox(
                          height: 30,
                          width: 30,
                          child: SvgPicture.asset(
                            "assets/challange/icons/share1.svg",
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                            onPressed: () {},
                            child: Text(
                              "Answer",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}