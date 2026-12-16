import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../models/meal_plan.dart';
import '../../providers/food_provider.dart';
import '../../providers/meal_plan_provider.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_theme.dart';
import '../../widgets/animations.dart';
import '../../widgets/app_components.dart';

class MealPlanFormScreen extends StatefulWidget {
  final DateTime selectedDate;
  final MealPlan? mealPlan;
  final int? initialFoodId;
  final String? initialMealType;

  const MealPlanFormScreen({
    super.key,
    required this.selectedDate,
    this.mealPlan,
    this.initialFoodId,
    this.initialMealType,
  });

  @override
  State<MealPlanFormScreen> createState() => _MealPlanFormScreenState();
}

class _MealPlanFormScreenState extends State<MealPlanFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();

  int? _selectedFoodId;
  String _selectedMealType = 'sahur';
  bool _isSaving = false;

  bool get _isEditing => widget.mealPlan != null;

  @override
  void initState() {
    super.initState();

    final plan = widget.mealPlan;
    if (plan != null) {
      _selectedFoodId = plan.foodId;
      _selectedMealType = plan.mealType;
      _notesController.text = plan.notes;
    } else {
      if (widget.initialMealType != null) {
        _selectedMealType = widget.initialMealType!;
      }
      if (widget.initialFoodId != null) {
        _selectedFoodId = widget.initialFoodId;
      }
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  String _formatDisplayDate(DateTime date) {
    return DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(date);
  }

  Future<void> _savePlan() async {
    if (_isSaving) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final date = widget.selectedDate;
    final mealDate =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    final mealPlan = MealPlan(
      id: widget.mealPlan?.id,
      foodId: _selectedFoodId,
      mealDate: mealDate,
      mealType: _selectedMealType,
      notes: _notesController.text.trim(),
    );

    final provider = context.read<MealPlanProvider>();

    bool success;
    try {
      success = _isEditing
          ? await provider.updateMealPlan(mealPlan)
          : await provider.addMealPlan(mealPlan);
    } catch (_) {
      success = false;
    }

    if (!mounted) return;
    setState(() => _isSaving = false);

    if (success) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: AppColors.olive,
            content: Text(
              _isEditing
                  ? 'Jadwal berhasil diperbarui!'
                  : 'Jadwal berhasil ditambahkan!',
            ),
          ),
        );
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: AppColors.error,
            content: Text(provider.error ?? 'Gagal menyimpan jadwal.'),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final foodProvider = context.watch<FoodProvider>();
    final foods = foodProvider.foods;

    final filteredFoods =
        foods.where((food) => food.category == _selectedMealType).toList();

    final selectedFoodExists =
        filteredFoods.any((food) => food.id == _selectedFoodId);

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Jadwal' : 'Tambah Jadwal'),
        backgroundColor: AppColors.cream,
        foregroundColor: AppColors.burgundy,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Atur Menu Ramadanmu',
                  style: AppTypography.pageTitle,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Pilih waktu makan dan hidangan yang ingin disiapkan.',
                  style: AppTypography.bodyMuted,
                ),
                const SizedBox(height: 24),
                _buildLabel('Tanggal'),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.calendar_month_rounded,
                          color: AppColors.burgundy,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _formatDisplayDate(widget.selectedDate),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                _buildLabel('Jenis Makan'),
                Row(
                  children: [
                    Expanded(
                      child: _MealTypeChip(
                        label: 'Sahur',
                        icon: Icons.wb_twilight_rounded,
                        isSelected: _selectedMealType == 'sahur',
                        onTap: _isSaving
                            ? null
                            : () {
                                if (_selectedMealType == 'sahur') return;
                                setState(() {
                                  _selectedMealType = 'sahur';
                                  _selectedFoodId = null;
                                });
                              },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MealTypeChip(
                        label: 'Berbuka',
                        icon: Icons.wb_sunny_rounded,
                        isSelected: _selectedMealType == 'iftar',
                        onTap: _isSaving
                            ? null
                            : () {
                                if (_selectedMealType == 'iftar') return;
                                setState(() {
                                  _selectedMealType = 'iftar';
                                  _selectedFoodId = null;
                                });
                              },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                _buildLabel('Pilih Menu'),
                DropdownButtonFormField<int>(
                  initialValue: selectedFoodExists ? _selectedFoodId : null,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    hintText: 'Pilih menu makanan',
                    prefixIcon: Icon(
                      Icons.restaurant_menu_rounded,
                      color: AppColors.burgundy,
                    ),
                  ),
                  items: filteredFoods.map((food) {
                    return DropdownMenuItem<int>(
                      value: food.id,
                      child: Text(
                        '${food.name} (${food.prepTime} mnt)',
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  validator: (value) {
                    if (value == null) {
                      return 'Silakan pilih menu makanan.';
                    }
                    return null;
                  },
                  onChanged: _isSaving
                      ? null
                      : (value) {
                          setState(() => _selectedFoodId = value);
                        },
                ),
                if (filteredFoods.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.info_outline_rounded,
                          size: 16,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Belum ada menu untuk jenis makan ini.',
                            style: AppTypography.caption,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 22),
                _buildLabel('Catatan (Opsional)'),
                TextFormField(
                  controller: _notesController,
                  maxLines: 4,
                  maxLength: 200,
                  enabled: !_isSaving,
                  decoration: const InputDecoration(
                    hintText: 'Contoh: Siapkan bahan sejak malam...',
                    prefixIcon: Icon(
                      Icons.edit_note_rounded,
                      color: AppColors.burgundy,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                PrimaryButton(
                  label: _isEditing ? 'Simpan Perubahan' : 'Simpan Jadwal',
                  icon: Icons.check_rounded,
                  isLoading: _isSaving,
                  onPressed: _savePlan,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _MealTypeChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback? onTap;

  const _MealTypeChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return PressScale(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: AnimatedContainer(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.burgundy : AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppColors.burgundy : AppColors.divider,
                width: 1.4,
              ),
              boxShadow: isSelected ? AppColors.softShadow : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: isSelected ? AppColors.gold : AppColors.burgundy,
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: isSelected ? AppColors.white : AppColors.burgundy,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
