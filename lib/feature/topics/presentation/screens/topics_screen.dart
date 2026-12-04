import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/app_search_field.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/feature/topics/data/repo/topics_repo.dart';
import 'package:elbarara/feature/topics/presentation/widgets/topic_card.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// "آيات حسب الموضوع": بحث بالمعنى بدل الكلمة بالتشكيل
// StatefulWidget بسيط لأن البحث محلي (مفيش API)
class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key});

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  final TopicsRepo _repo = Injection.getIt<TopicsRepo>();
  String _query = "";

  @override
  Widget build(BuildContext context) {
    final topics = _query.trim().isEmpty ? _repo.topics : _repo.search(_query);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(
              title: "آيات حسب الموضوع",
              subtitle: "اكتب اللي في بالك: قلق، رزق، صبر...",
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppSearchField(
                hint: "ابحث بموضوع أو إحساس...",
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            Gap(12.h),
            Expanded(
              child: topics.isEmpty
                  ? const EmptyMessage(
                      message: "مفيش موضوع بالكلمة دي\nجرّب كلمة تانية زي: حزن، توبة، دعاء",
                    )
                  : GridView.builder(
                      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                      itemCount: topics.length,
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 260,
                        mainAxisSpacing: 10.h,
                        crossAxisSpacing: 10.w,
                        mainAxisExtent: 70.h,
                      ),
                      itemBuilder: (context, index) => TopicCard(
                        topic: topics[index],
                        onTap: () => AppNavigation.push(
                          context,
                          AppRoutes.topicDetails,
                          extra: topics[index].id,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
