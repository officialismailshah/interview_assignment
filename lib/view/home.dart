import 'package:assignment/data.dart';
import 'package:assignment/view/components/categories.dart';
import 'package:assignment/view/components/custom_bottom_nav.dart';
import 'package:assignment/view/components/header.dart';
import 'package:assignment/view/components/title.dart';
import 'package:assignment/view/components/tool_card.dart';
import 'package:flutter/material.dart';

class HomeworkToolkitScreen extends StatelessWidget {
  const HomeworkToolkitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: .symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                SizedBox(height: 20),
                // Header with greeting and points
                Header(),
                SizedBox(height: 32),
                // Title
                CustomTitle(),
                SizedBox(height: 24),
                // Category chips
                Categories(),
                SizedBox(height: 24),
                // Grid of tools
                GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                  ),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    final tool = tools[index];
                    return ToolCard(
                      icon: tool.icon,
                      title: tool.title,
                      description: tool.description,
                      color: tool.color,
                    );
                  },
                  itemCount: tools.length,
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustoBottomNav(),
    );
  }
}
