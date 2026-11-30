import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/widgets/app_search_field.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/azkar/presentation/cubit/azkar_cubit.dart';
import 'package:elbarara/feature/azkar/presentation/cubit/azkar_states.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/category_chips.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/dua_card.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class DuasTab extends StatelessWidget {
  const DuasTab({super.key, required this.state});
  final AzkarStates state;

  @override
  Widget build(BuildContext context) {
    final cubit = AzkarCubit.get(context);
    if (state is AzkarGetDuasErrorState) {
      return ErrorRetryWidget(onRetry: cubit.getDuas);
    }
    if (cubit.duas.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primary),
      );
    }
    final duas = cubit.filteredDuas;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: AppSearchField(
            hint: "ابحث في الأدعية والأذكار...",
            onChanged: cubit.searchDuas,
          ),
        ),
        Gap(12.h),
        CategoryChips(
          categories: cubit.categories,
          selected: cubit.selectedCategory,
          onSelected: cubit.selectCategory,
        ),
        Gap(12.h),
        Expanded(
          child: duas.isEmpty
              ? const EmptyMessage(message: "مفيش أذكار بالبحث ده")
              : ListView.builder(
                  padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                  itemCount: duas.length,
                  itemBuilder: (context, index) {
                    final dua = duas[index];
                    return DuaCard(
                      dua: dua,
                      count: cubit.counters[dua.id] ?? 0,
                      onCount: () => cubit.incrementCounter(dua),
                      onReset: () => cubit.resetCounter(dua),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
