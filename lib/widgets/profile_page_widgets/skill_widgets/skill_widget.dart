import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:problemx/models/profile_models/skills_model.dart';
import 'package:problemx/widgets/profile_page_widgets/post_page_widget.dart';

class SkillWidget extends StatefulWidget {
  const SkillWidget({super.key});

  @override
  State<SkillWidget> createState() => _SkillWidgetState();
}

class _SkillWidgetState extends State<SkillWidget> {
  List<SkillsModel> skills = [
    // SkillsModel(skillName: "Java", proficiency: 90, category: "Programming"),
    // SkillsModel(skillName: "C", proficiency: 50, category: "Programming"),
    // SkillsModel(skillName: "Dart", proficiency: 95, category: "Programming"),
  ];
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    ColorScheme colorScheme = theme.colorScheme;
    return Container(
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 3,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ListTile(
                  leading: SvgPicture.asset(
                    "assets/profile_page_icons/brain-illustration-1-svgrepo-com.svg",
                    width: 25,
                    colorFilter: ColorFilter.mode(
                      colorScheme.onSurface,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: Text("Skills & Expertise"),
                  trailing: Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: theme.shadowColor.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 5,
                        ),
                      ],
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    //add skill button
                    child: TextButton.icon(
                      onPressed: () {
                        _addSkill(context);
                      },
                      label: Text(
                        "Add Skill",
                        style: theme.textTheme.labelSmall!.copyWith(color: colorScheme.onSurface),
                      ),
                      icon: Icon(Icons.add, color: colorScheme.onSurface),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20,),
          //skill cards generator
          if(skills.isEmpty)
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text("Add your Skills", style: theme.textTheme.headlineMedium!.copyWith(color: colorScheme.onSurface),),
            ),
          if(skills.isNotEmpty)
          ...List.generate(skills.length, (i) {
            SkillsModel skill = skills[i];
            return _skillCardBuilder(skill, theme, colorScheme);
          }),
        ],
      ),
    );
  }

  _addSkill(BuildContext context) {
    final TextEditingController skillCtrl = TextEditingController();
    final TextEditingController skillLevelCtrl = TextEditingController();
    final TextEditingController categoryCtrl = TextEditingController();
    List<String> category = [
      "Programming",
      "Business",
      "Design",
      "Data",
      "IOT",
      "Others",
    ];
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            children: [
              //input for skill name and proficiency
              customInputs(
                context,
                skillCtrl,
                "Add your Skill *",
                "Ex: Java",
                1,
              ),
              customInputs(context, skillLevelCtrl, "Proficiency", "Ex: 90", 1),

              // dropdown for category
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownMenu(
                  controller: categoryCtrl,
                  onSelected: (val) {
                    categoryCtrl.text = category[val!];
                  },
                  hintText: "Select your Category",
                  width: MediaQuery.sizeOf(context).width * 0.9,
                  dropdownMenuEntries: List.generate(category.length, (i) {
                    return DropdownMenuEntry(value: i, label: category[i]);
                  }),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    //add button
                    Container(
                      margin: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      child: TextButton(
                        onPressed: () {
                          if (skillCtrl.text.isNotEmpty &&
                              skillLevelCtrl.text.isNotEmpty &&
                              categoryCtrl.text.isNotEmpty) {
                            skills.add(
                              SkillsModel(
                                skillName: skillCtrl.text.trim(),
                                proficiency:
                                    int.tryParse(skillLevelCtrl.text.trim())!,
                                category: categoryCtrl.text.toString(),
                              ),
                            );
                            skillCtrl.clear();
                            skillLevelCtrl.clear();
                            categoryCtrl.clear();
                            Navigator.pop(context);
                            setState(() {});
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor:
                                    Theme.of(context).colorScheme.onSurface,
                                content: Text(
                                  "Please fill all the fields",
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyMedium!.copyWith(
                                    color: Theme.of(context).cardColor,
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                        child: Text(
                          "Add",
                          style: Theme.of(
                            context,
                          ).textTheme.labelSmall!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    //cancel button
                    Container(
                      margin: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "Cancel",
                          style: Theme.of(
                            context,
                          ).textTheme.labelSmall!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

Widget _skillCardBuilder(SkillsModel skill, ThemeData theme, ColorScheme colorScheme){
  return Container(
              padding: EdgeInsets.all(4),
              margin: EdgeInsets.only(bottom: 16),
              width: MediaQuery.sizeOf(context).width * 0.8,
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    leading: Text(skill.skillName, style: theme.textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold, color: colorScheme.onSurface),),
                    trailing: Chip(
                      side: BorderSide(style: BorderStyle.none),
                      backgroundColor: colorScheme.primary.withOpacity(0.1),
                      label: Text(skill.category, style: theme.textTheme.labelSmall!.copyWith(color: colorScheme.onSurface.withAlpha(200)),)),
                  ),
                  SizedBox(height: 12,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text("Proficiency", style: theme.textTheme.labelMedium!.copyWith(color: colorScheme.onSurface),),
                  ),
                 Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 12),
                   child: LinearPercentIndicator(
                    lineHeight: 8,
                    barRadius: Radius.circular(12),
                    trailing: Text("${skill.proficiency}%", style: theme.textTheme.labelSmall!.copyWith(color: colorScheme.onSurface),),
                    progressColor: colorScheme.onSurface,
                    percent: skill.proficiency/100,
                   ),
                 )
                  
                ],
              ),
            );
}
}
