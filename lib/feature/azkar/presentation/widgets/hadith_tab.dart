import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/widgets/app_search_field.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/azkar/presentation/cubit/azkar_cubit.dart';
import 'package:elbarara/feature/azkar/presentation/cubit/azkar_states.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/collection_card.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/hadith_card.dart';
import 'package:elbarara/feature/home/presentation/widgets/hadith_collection_name.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key, required this.state});
  final AzkarStates state;

  @override
  Widget build(BuildContext context) {
    final cubit = AzkarCubit.get(context);
    if (state is AzkarGetCollectionsErrorState) {
      return ErrorRetryWidget(onRetry: cubit.getCollections);
    }
    final collections = cubit.collections;
    if (collections == null) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primary),
      );
    }
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: AppSearchField(
            // البحث بيتم لما المستخدم يدوس "بحث" في الكيبورد
            hint: "ابحث في الأحاديث (بالإنجليزي)...",
            onChanged: (query) {
              if (query.isEmpty) cubit.searchHadith("");
            },
            onSubmitted: cubit.searchHadith,
          ),
        ),
        Gap(12.h),
        SizedBox(
          height: 110.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: collections.length,
            separatorBuilder: (context, index) => Gap(10.w),
            itemBuilder: (context, index) => CollectionCard(
              collection: collections[index],
              isSelected: collections[index].key == cubit.selectedCollection,
              onTap: () => cubit.selectCollection(collections[index].key!),
            ),
          ),
        ),
        Gap(12.h),
        Expanded(child: _buildHadiths(context, cubit)),
      ],
    );
  }

  Widget _buildHadiths(BuildContext context, AzkarCubit cubit) {
    if (state is AzkarGetHadithsLoadingState) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primary),
      );
    }
    if (state is AzkarGetHadithsErrorState && cubit.hadiths.isEmpty) {
      return ErrorRetryWidget(onRetry: cubit.getHadiths);
    }
    if (cubit.hadiths.isEmpty) {
      return const EmptyMessage(message: "مفيش أحاديث بالبحث ده");
    }
    return NotificationListener<ScrollNotification>(
      // pagination: لما نقرّب من الآخر نحمّل الصفحة اللي بعدها
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 300) cubit.loadMoreHadiths();
        return false;
      },
      child: ListView.builder(
        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
        itemCount: cubit.hadiths.length + (cubit.hasMoreHadiths ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == cubit.hadiths.length) {
            return Padding(
              padding: EdgeInsets.all(16.r),
              child: Center(
                child: CircularProgressIndicator(color: context.colors.primary),
              ),
            );
          }
          final hadith = cubit.hadiths[index];
          return HadithCard(
            hadith: hadith,
            collectionName: hadithCollectionName(hadith.collection),
            onTap: () => AppNavigation.push(
              context,
              AppRoutes.hadithReader,
              extra: hadith,
            ),
          );
        },
      ),
    );
  }
}
