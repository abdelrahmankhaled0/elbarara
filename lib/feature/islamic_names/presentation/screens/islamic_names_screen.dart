import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/app_search_field.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/core/widgets/segmented_tabs.dart';
import 'package:elbarara/feature/islamic_names/presentation/cubit/islamic_names_cubit.dart';
import 'package:elbarara/feature/islamic_names/presentation/cubit/islamic_names_states.dart';
import 'package:elbarara/feature/islamic_names/presentation/widgets/islamic_name_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class IslamicNamesScreen extends StatelessWidget {
  const IslamicNamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = IslamicNamesCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<IslamicNamesCubit, IslamicNamesStates>(
          builder: (context, state) {
            final names = cubit.filteredNames;
            return Column(
              children: [
                const AppHeader(
                  title: "معاني الأسماء",
                  subtitle: "دليل الأسماء الإسلامية",
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    children: [
                      AppSearchField(
                        hint: "ابحث عن اسم أو معنى...",
                        onChanged: cubit.search,
                      ),
                      Gap(12.h),
                      SegmentedTabs(
                        tabs: const ["الكل", "أولاد", "بنات"],
                        currentIndex: cubit.currentTab,
                        onChanged: cubit.changeTab,
                      ),
                    ],
                  ),
                ),
                Gap(12.h),
                Expanded(
                  child: switch (state) {
                    IslamicNamesGetNamesErrorState() => ErrorRetryWidget(
                      onRetry: cubit.getNames,
                    ),
                    _ when cubit.names.isEmpty => Center(
                      child: CircularProgressIndicator(
                        color: context.colors.primary,
                      ),
                    ),
                    _ when names.isEmpty => const EmptyMessage(
                      message: "مفيش أسماء بالبحث ده",
                    ),
                    _ => ListView.builder(
                      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                      itemCount: names.length,
                      itemBuilder: (context, index) =>
                          IslamicNameCard(name: names[index]),
                    ),
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
