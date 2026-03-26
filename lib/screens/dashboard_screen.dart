import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../widgets/top_bar.dart';
import '../widgets/welcome_banner.dart';
import '../widgets/stats_row.dart';
import '../widgets/activity_list.dart';
import '../widgets/project_list.dart';
import '../widgets/quick_actions.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/section_label.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  int _tab = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: C.bg,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20,20,20,24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: const [

              TopBar(),
              SizedBox(height: 22),

              WelcomeBanner(),
              SizedBox(height: 24),

              StatsRow(),
              SizedBox(height: 24),

              SectionLabel("Recent Activity"),
              SizedBox(height: 12),

              ActivityList(),
              SizedBox(height: 24),

              SectionLabel("Top Projects"),
              SizedBox(height: 12),

              ProjectList(),
              SizedBox(height: 24),

              SectionLabel("Quick Actions"),
              SizedBox(height: 12),

              QuickActions(),
              SizedBox(height: 90),

            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNav(),

    );
  }
}