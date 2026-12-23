import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../models/food.dart';
import '../../models/meal_plan.dart';
import '../../providers/food_provider.dart';
import '../../providers/meal_plan_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';
import '../../widgets/food_image.dart';
import '../food_detail_screen.dart';
import 'meal_plan_form_screen.dart';

class MealPlanScreen extends StatefulWidget {
  final DateTime? initialSelectedDate;

  const MealPlanScreen({
    super.key,
    this.initialSelectedDate,
  });

  @override
  State<MealPlanScreen> createState() => _MealPlanScreenState();
}

class _MealPlanScreenState extends State<MealPlanScreen> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;

  @override
  void initState() {
    super.initState();

    final initialDate = widget.initialSelectedDate ?? DateTime.now();
    _focusedDay = DateTime(
      initialDate.year,
      initialDate.month,
      initialDate.day,
    );
    _selectedDay = _focusedDay;
  }

  String _formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  String _formatDisplayDate(DateTime date) {
    return DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(date);
  }

  Future<void> _openForm({MealPlan? mealPlan}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MealPlanFormScreen(
          selectedDate: _selectedDay,
          mealPlan: mealPlan,
        ),
      ),
    );

    if (!mounted) return;
    setState(() {});
  }

  Future<void> _deletePlan(MealPlan plan) async {
    if (plan.id == null) return;
    final colors = context.appColors;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: colors.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        title: Text(
          'Hapus Jadwal?',
          style: TextStyle(
            color: colors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Apakah kamu yakin ingin menghapus jadwal makan ini?',
          style: TextStyle(color: colors.textPrimary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: AppColors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final success =
        await context.read<MealPlanProvider>().deleteMealPlan(plan.id!);

    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: success ? colors.success : colors.error,
          content: Text(
            success ? 'Jadwal berhasil dihapus.' : 'Gagal menghapus jadwal.',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('Meal Planner'),
      ),
      floatingActionButton: PressScale(
        child: FloatingActionButton.extended(
          onPressed: () => _openForm(),
          backgroundColor: colors.primary,
          foregroundColor: colors.accent,
          tooltip: 'Tambah Jadwal',
          icon: const Icon(Icons.add_rounded),
          label: const Text(
            'Tambah Jadwal',
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
      body: Consumer2<MealPlanProvider, FoodProvider>(
        builder: (context, mealProvider, foodProvider, child) {
          if (mealProvider.isLoading) {
            return const AppLoadingState(message: 'Memuat jadwal makan...');
          }

          if (mealProvider.error != null) {
            return AppErrorState(
              title: 'Gagal Memuat Jadwal',
              message: mealProvider.error!,
              onRetry: mealProvider.loadMealPlans,
            );
          }

          final selectedKey = _formatDate(_selectedDay);
          final selectedDatePlans = mealProvider.getPlansByDate(selectedKey)
            ..sort((a, b) {
              const order = {'sahur': 0, 'iftar': 1};
              return (order[a.mealType] ?? 2)
                  .compareTo(order[b.mealType] ?? 2);
            });

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
            children: [
              _buildCalendar(mealProvider, colors, reduceMotion),
              const SizedBox(height: 20),
              AnimatedSwitcher(
                duration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 260),
                switchInCurve: Curves.easeOutCubic,
                child: Column(
                  key: ValueKey(selectedKey),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeading(
                      title: _formatDisplayDate(_selectedDay),
                      subtitle: selectedDatePlans.isEmpty
                          ? 'Belum ada menu terjadwal untuk hari ini'
                          : '${selectedDatePlans.length} jadwal makan tersimpan',
                    ),
                    const SizedBox(height: 14),
                    if (selectedDatePlans.isEmpty)
                      AppEmptyState(
                        icon: Icons.event_available_rounded,
                        title: 'Belum Ada Jadwal',
                        subtitle:
                            'Tambahkan rencana sahur atau berbuka untuk tanggal ini agar persiapan lebih mudah.',
                        actionLabel: 'Tambah Jadwal',
                        onAction: () => _openForm(),
                      )
                    else
                      ...selectedDatePlans.asMap().entries.map(
                            (entry) => StaggeredReveal(
                              index: entry.key,
                              child: _buildPlanCard(
                                entry.value,
                                foodProvider.foods,
                              ),
                            ),
                          ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Animation #9: Smooth animated calendar day selection.
  Widget _buildCalendar(
    MealPlanProvider provider,
    AppThemeColors colors,
    bool reduceMotion,
  ) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: colors.divider),
        boxShadow: colors.softShadow,
      ),
      child: TableCalendar<MealPlan>(
        locale: 'id_ID',
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2035, 12, 31),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = DateTime(
              selectedDay.year,
              selectedDay.month,
              selectedDay.day,
            );
            _focusedDay = focusedDay;
          });
        },
        onPageChanged: (focusedDay) {
          _focusedDay = focusedDay;
        },
        eventLoader: (day) => provider.getPlansByDate(_formatDate(day)),
        calendarStyle: CalendarStyle(
          outsideDaysVisible: false,
          weekendTextStyle: TextStyle(color: colors.primary),
          defaultTextStyle: TextStyle(color: colors.textPrimary),
        ),
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          titleTextStyle: TextStyle(
            color: colors.primary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
          leftChevronIcon: Icon(
            Icons.chevron_left_rounded,
            color: colors.primary,
          ),
          rightChevronIcon: Icon(
            Icons.chevron_right_rounded,
            color: colors.primary,
          ),
        ),
        calendarBuilders: CalendarBuilders<MealPlan>(
          selectedBuilder: (context, day, focusedDay) {
            return _AnimatedCalendarCell(
              day: day,
              isSelected: true,
              isToday: isSameDay(day, DateTime.now()),
              reduceMotion: reduceMotion,
            );
          },
          todayBuilder: (context, day, focusedDay) {
            return _AnimatedCalendarCell(
              day: day,
              isSelected: false,
              isToday: true,
              reduceMotion: reduceMotion,
            );
          },
          defaultBuilder: (context, day, focusedDay) {
            return _AnimatedCalendarCell(
              day: day,
              isSelected: false,
              isToday: false,
              reduceMotion: reduceMotion,
            );
          },
          markerBuilder: (context, day, events) {
            if (events.isEmpty) return null;
            final hasSahur = events.any((e) => e.mealType == 'sahur');
            final hasIftar = events.any((e) => e.mealType == 'iftar');

            return Positioned(
              bottom: 4,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (hasSahur)
                    Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.symmetric(horizontal: 1.5),
                      decoration: BoxDecoration(
                        color: colors.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                  if (hasIftar)
                    Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.symmetric(horizontal: 1.5),
                      decoration: BoxDecoration(
                        color: colors.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPlanCard(MealPlan plan, List<Food> foods) {
    final colors = context.appColors;
    final matchingFoods = foods.where((food) => food.id == plan.foodId).toList();
    final Food? linkedFood =
        matchingFoods.isNotEmpty ? matchingFoods.first : null;
    final foodName = linkedFood?.name ?? 'Menu tidak ditemukan';
    final isSahur = plan.mealType == 'sahur';

    return PressScale(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colors.divider),
          boxShadow: colors.softShadow,
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: linkedFood == null
                ? () => _openForm(mealPlan: plan)
                : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FoodDetailScreen(
                          food: linkedFood,
                          heroTag: 'planner_food_${plan.id}_${linkedFood.id}',
                        ),
                      ),
                    );
                  },
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  if (linkedFood != null)
                    FoodImage(
                      imagePath: linkedFood.image,
                      title: linkedFood.name,
                      category: linkedFood.category,
                      width: 64,
                      height: 64,
                      borderRadius: BorderRadius.circular(15),
                      heroTag: 'planner_food_${plan.id}_${linkedFood.id}',
                      iconSize: 26,
                    )
                  else
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: isSahur
                            ? colors.primary.withValues(alpha: 0.08)
                            : colors.accent.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(
                        isSahur
                            ? Icons.wb_twilight_rounded
                            : Icons.wb_sunny_rounded,
                        color: colors.primary,
                        size: 28,
                      ),
                    ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isSahur
                                ? colors.primary.withValues(alpha: 0.08)
                                : colors.accent.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isSahur
                                    ? Icons.wb_twilight_rounded
                                    : Icons.wb_sunny_rounded,
                                size: 12,
                                color: colors.primary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                isSahur ? 'Sahur' : 'Iftar',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: colors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          foodName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.cardTitle.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (plan.notes.isNotEmpty) ...[
                          const SizedBox(height: 3),
                          Text(
                            plan.notes,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.bodyMuted.copyWith(
                              fontSize: 12,
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: Icon(
                      Icons.more_vert_rounded,
                      color: colors.textSecondary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    onSelected: (value) {
                      if (value == 'edit') {
                        _openForm(mealPlan: plan);
                      } else if (value == 'delete') {
                        _deletePlan(plan);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit_rounded, size: 18),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(
                              Icons.delete_outline_rounded,
                              size: 18,
                              color: colors.error,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Hapus',
                              style: TextStyle(color: colors.error),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedCalendarCell extends StatelessWidget {
  final DateTime day;
  final bool isSelected;
  final bool isToday;
  final bool reduceMotion;

  const _AnimatedCalendarCell({
    required this.day,
    required this.isSelected,
    required this.isToday,
    required this.reduceMotion,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final bgColor = isSelected
        ? colors.primary
        : isToday
            ? colors.accent.withValues(alpha: 0.25)
            : Colors.transparent;

    final textColor = isSelected
        ? colors.onPrimary
        : isToday
            ? colors.primary
            : colors.textPrimary;

    return Center(
      child: AnimatedScale(
        scale: (isSelected && !reduceMotion) ? 1.08 : 1.0,
        duration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration:
              reduceMotion ? Duration.zero : const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
            border: isToday && !isSelected
                ? Border.all(color: colors.accent, width: 1.5)
                : null,
          ),
          child: Text(
            '${day.day}',
            style: TextStyle(
              color: textColor,
              fontWeight:
                  isSelected || isToday ? FontWeight.w700 : FontWeight.w500,
              fontSize: 13.5,
            ),
          ),
        ),
      ),
    );
  }
}
