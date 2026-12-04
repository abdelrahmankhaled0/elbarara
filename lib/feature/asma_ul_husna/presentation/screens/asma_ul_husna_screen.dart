import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/feature/why/data/repo/why_repo.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/app_search_field.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/asma_ul_husna/presentation/cubit/asma_ul_husna_cubit.dart';
import 'package:elbarara/feature/asma_ul_husna/presentation/cubit/asma_ul_husna_states.dart';
import 'package:elbarara/feature/asma_ul_husna/presentation/widgets/allah_name_card.dart';
import 'package:elbarara/feature/asma_ul_husna/presentation/widgets/allah_name_details_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AsmaUlHusnaScreen extends StatelessWidget {
  const AsmaUlHusnaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = AsmaUlHusnaCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: "أسماء الله الحسنى",
              subtitle: "٩٩ اسمًا · تأمّل وتعبّد",
              trailing: IconButton(
                tooltip: "ليه أتعلم أسماء الله الحسنى؟",
                onPressed: () => AppNavigation.push(
                  context,
                  AppRoutes.whyArticle,
                  extra: WhyRepo.asmaId,
                ),
                icon: Icon(
                  Icons.help_outline_rounded,
                  color: context.colors.primary,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppSearchField(
                hint: "ابحث في الأسماء...",
                onChanged: cubit.search,
              ),
            ),
            Gap(12.h),
            Expanded(
              child: BlocBuilder<AsmaUlHusnaCubit, AsmaUlHusnaStates>(
                builder: (context, state) {
                  if (state is AsmaUlHusnaGetNamesErrorState) {
                    return ErrorRetryWidget(onRetry: cubit.getNames);
                  }
                  if (cubit.names.isEmpty) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: context.colors.primary,
                      ),
                    );
                  }
                  if (cubit.filteredNames.isEmpty) {
                    return const EmptyMessage(message: "مفيش اسم بالبحث ده");
                  }
                  return GridView.builder(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                    itemCount: cubit.filteredNames.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10.h,
                      crossAxisSpacing: 10.w,
                      mainAxisExtent: 130.h,
                    ),
                    itemBuilder: (context, index) {
                      final name = cubit.filteredNames[index];
                      return AllahNameCard(
                        name: name,
                        onTap: () => showAllahNameDetailsSheet(context, name),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
