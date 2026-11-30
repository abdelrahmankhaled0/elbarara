import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/empty_message.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/feature/mutashabihat/presentation/cubit/mutashabihat_cubit.dart';
import 'package:elbarara/feature/mutashabihat/presentation/cubit/mutashabihat_states.dart';
import 'package:elbarara/feature/mutashabihat/presentation/widgets/mutashabih_card.dart';
import 'package:elbarara/feature/mutashabihat/presentation/widgets/surah_selector.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class MutashabihatScreen extends StatelessWidget {
  const MutashabihatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<MutashabihatCubit, MutashabihatStates>(
          builder: (context, state) {
            final cubit = MutashabihatCubit.get(context);
            return Column(
              children: [
                const AppHeader(
                  title: "متشابهات القرآن",
                  subtitle: "قارن بين الآيات المتشابهة",
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: SurahSelector(
                    surahs: cubit.surahs,
                    selectedSurah: cubit.selectedSurah,
                    onChanged: cubit.selectSurah,
                  ),
                ),
                Gap(12.h),
                Expanded(child: _buildBody(context, cubit, state)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    MutashabihatCubit cubit,
    MutashabihatStates state,
  ) {
    if (state is MutashabihatGetVersesLoadingState ||
        state is MutashabihatInitialState) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primary),
      );
    }
    if (state is MutashabihatGetVersesErrorState && cubit.verses.isEmpty) {
      return ErrorRetryWidget(onRetry: cubit.getVerses);
    }
    if (cubit.verses.isEmpty) {
      return const EmptyMessage(message: "لا توجد متشابهات في هذه السورة");
    }
    return NotificationListener<ScrollNotification>(
      // لما نقرّب من آخر القائمة نحمّل الصفحة اللي بعدها
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 300) cubit.loadMore();
        return false;
      },
      child: ListView.builder(
        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
        itemCount: cubit.verses.length + (cubit.hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == cubit.verses.length) {
            return Padding(
              padding: EdgeInsets.all(16.r),
              child: Center(
                child: CircularProgressIndicator(color: context.colors.primary),
              ),
            );
          }
          return MutashabihCard(index: index + 1, verse: cubit.verses[index]);
        },
      ),
    );
  }
}
