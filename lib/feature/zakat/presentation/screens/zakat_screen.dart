import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/core/widgets/error_retry_widget.dart';
import 'package:elbarara/core/widgets/segmented_tabs.dart';
import 'package:elbarara/feature/zakat/presentation/cubit/zakat_cubit.dart';
import 'package:elbarara/feature/zakat/presentation/cubit/zakat_states.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/format_money.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/nisab_card.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/water_source_selector.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/zakat_guide.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/zakat_input_field.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/zakat_prices_card.dart';
import 'package:elbarara/feature/zakat/presentation/widgets/zakat_result_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ZakatScreen extends StatelessWidget {
  const ZakatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = ZakatCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          // لمسة برّه الخانات بتقفل الكيبورد
          onTap: () => FocusScope.of(context).unfocus(),
          child: BlocConsumer<ZakatCubit, ZakatStates>(
            listener: (context, state) {
              if (state is ZakatCalculateErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "تعذّر حساب الزكاة، حاول مرة أخرى",
                      style: TextStyle(fontFamily: AppFonts.cairoFont),
                    ),
                  ),
                );
              }
            },
            builder: (context, state) {
              final moneyResult = cubit.moneyResult;
              final agricultureResult = cubit.agricultureResult;
              return Column(
                children: [
                  const AppHeader(
                    title: "حاسبة الزكاة",
                    subtitle: "زكاة المال وزكاة الزروع",
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                      child: Column(
                        children: [
                          if (state is ZakatGetPricesErrorState)
                            ErrorRetryWidget(
                              onRetry: cubit.getPrices,
                              message: "تعذّر تحميل أسعار الذهب والفضة",
                            )
                          else ...[
                            ZakatPricesCard(prices: cubit.prices),
                            Gap(12.h),
                            NisabCard(
                              prices: cubit.prices,
                              aboveNisab: cubit.currentTab == 0
                                  ? moneyResult?.aboveNisab
                                  : null,
                            ),
                          ],
                          Gap(16.h),
                          SegmentedTabs(
                            tabs: const ["زكاة المال", "زكاة الزروع"],
                            currentIndex: cubit.currentTab,
                            onChanged: cubit.changeTab,
                          ),
                          Gap(12.h),
                          if (cubit.currentTab == 0) ...[
                            ZakatInputField(
                              label: "النقد والحسابات البنكية",
                              controller: cubit.cashController,
                              suffix: AppConstants.currencySymbol,
                            ),
                            ZakatInputField(
                              label: "الذهب (بالجرام)",
                              controller: cubit.goldGramsController,
                              suffix: "جرام",
                            ),
                            ZakatInputField(
                              label: "عروض التجارة",
                              controller: cubit.businessGoodsController,
                              suffix: AppConstants.currencySymbol,
                            ),
                            ZakatInputField(
                              label: "الديون المستحقة عليك",
                              controller: cubit.liabilitiesController,
                              suffix: AppConstants.currencySymbol,
                              icon: Icons.arrow_downward_rounded,
                            ),
                          ] else ...[
                            ZakatInputField(
                              label: "قيمة المحصول",
                              controller: cubit.harvestValueController,
                              suffix: AppConstants.currencySymbol,
                            ),
                            Gap(4.h),
                            WaterSourceSelector(
                              selected: cubit.waterSource,
                              onChanged: cubit.changeWaterSource,
                            ),
                          ],
                          Gap(12.h),
                          SizedBox(
                            width: double.infinity,
                            height: 48.h,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: context.colors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                              ),
                              onPressed: state is ZakatCalculateLoadingState
                                  ? null
                                  : () {
                                      FocusScope.of(context).unfocus();
                                      cubit.calculate();
                                    },
                              child: state is ZakatCalculateLoadingState
                                  ? SizedBox(
                                      width: 20.r,
                                      height: 20.r,
                                      child: const CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      "احسب الزكاة",
                                      style: TextStyle(
                                        fontFamily: AppFonts.cairoFont,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w800,
                                        color: context.colors.onCard,
                                      ),
                                    ),
                            ),
                          ),
                          Gap(16.h),
                          if (cubit.currentTab == 0 && moneyResult != null)
                            ZakatResultCard(
                              title: "الزكاة المستحقة (٢٫٥٪)",
                              amount: moneyResult.zakatDue,
                              subtitle: moneyResult.aboveNisab == true
                                  ? "من صافي أموال ${formatMoney(moneyResult.breakdown?.netZakatableWealth)}"
                                  : "صافي أموالك ${formatMoney(moneyResult.breakdown?.netZakatableWealth)} أقل من النصاب، فلا زكاة عليك",
                            ),
                          if (cubit.currentTab == 1 &&
                              agricultureResult != null)
                            ZakatResultCard(
                              title:
                                  "زكاة الزروع (${agricultureResult.waterSource == 'rain' ? '١٠٪' : '٥٪'})",
                              amount: agricultureResult.zakatDue,
                              subtitle:
                                  "من قيمة محصول ${formatMoney(agricultureResult.value)}",
                            ),
                          Gap(12.h),
                          const ZakatGuide(),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
