import 'dart:io';
import 'package:edulearn_mobile/core/di/injection_container.dart';
import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/feature/course/domain/params/edit_course_params.dart';
import 'package:edulearn_mobile/feature/course/presentation/cubit/edit_information_course/edit_information_course_cubit.dart';
import 'package:edulearn_mobile/feature/course/presentation/widget/custom_app_bar_course.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entity/course_list_item_entity.dart';
import '../widget/coure_price_section.dart';
import '../widget/course_text_field.dart';
import '../widget/course_thumbnail_section.dart';
import '../widget/custom_change_status_course.dart';
import '../widget/section_title.dart';

class EditInformationCourse extends StatefulWidget {
  const EditInformationCourse({super.key});

  @override
  State<EditInformationCourse> createState() => _EditInformationCourseState();
}

class _EditInformationCourseState extends State<EditInformationCourse> {
  final _formKey = GlobalKey<FormState>();
  final _imagePicker = ImagePicker();

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _discountController = TextEditingController();

  final _isFree = ValueNotifier(false);
  final _hasDiscount = ValueNotifier(false);
  final _freeUntil = ValueNotifier<DateTime?>(null);
  final _hasChanges = ValueNotifier(false);

  File? _thumbnailImage;
  CourseListItemEntity? _course;
  String _originalPrice = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_course != null) return;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is! CourseListItemEntity) return;

    _course = args;
    _originalPrice = args.price == 0 ? '' : _formatNumber(args.price);

    _titleController.text = args.title;
    _priceController.text = _originalPrice;
    _isFree.value = args.price == 0;

    // Listen only after prefilling, so setup does not count as a change.
    Listenable.merge([
      _titleController,
      _descriptionController,
      _priceController,
      _discountController,
      _isFree,
      _hasDiscount,
      _freeUntil,
    ]).addListener(_checkForChanges);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _discountController.dispose();
    _isFree.dispose();
    _hasDiscount.dispose();
    _freeUntil.dispose();
    _hasChanges.dispose();
    super.dispose();
  }

  static String _formatNumber(num value) =>
      value % 1 == 0 ? value.toInt().toString() : value.toString();

  void _checkForChanges() {
    final course = _course!;
    _hasChanges.value =
        _titleController.text.trim() != course.title.trim() ||
        _descriptionController.text.trim().isNotEmpty ||
        _priceController.text.trim() != _originalPrice ||
        _discountController.text.trim().isNotEmpty ||
        _isFree.value != (course.price == 0) ||
        _hasDiscount.value ||
        _freeUntil.value != null ||
        _thumbnailImage != null;
  }

  Future<void> _pickFreeUntil() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final current = _freeUntil.value;

    final picked = await showDatePicker(
      context: context,
      // initialDate must not be before firstDate, or the picker asserts.
      initialDate: current != null && !current.isBefore(today)
          ? current
          : today.add(const Duration(days: 7)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 365 * 2)),
    );
    if (picked == null || !mounted) return;

    // End of the chosen day, not 00:00 at its start.
    _freeUntil.value = DateTime(
      picked.year,
      picked.month,
      picked.day,
      23,
      59,
      59,
    );
  }

  Future<void> _pickImage() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1200,
    );
    if (image == null || !mounted) return;

    setState(() => _thumbnailImage = File(image.path));
    _checkForChanges();
  }

  Future<bool> _confirm(String title, String message) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(message, textAlign: TextAlign.center),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(sheetContext, false),
                      child: const Text('No'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(sheetContext, true),
                      child: const Text('Yes'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    return result ?? false;
  }

  Future<void> _save(BuildContext blocContext) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final cubit = blocContext.read<EditInformationCourseCubit>();
    final confirmed = await _confirm(
      'Save changes',
      'Are you sure you want to edit this course?',
    );
    if (!confirmed || !mounted) return;

    cubit.editCourse(params: _buildParams());
  }

  EditCourseParams _buildParams() {
    final isFree = _isFree.value;
    final price = _priceController.text.trim();
    final discountText = _discountController.text.trim();
    final discount = !isFree && _hasDiscount.value && discountText.isNotEmpty
        ? discountText
        : null;

    return EditCourseParams(
      id: _course!.id,
      title: _titleController.text.trim(),
      des: _descriptionController.text.trim(),
      thumbnail: _thumbnailImage,
      price: isFree ? '0' : (price.isNotEmpty ? price : null),
      discount: discount,
      startDate: discount != null ? DateTime.now() : null,
      endDate: isFree ? _freeUntil.value : null,
      isFree: isFree,
    );
  }

  Future<void> _onPop(bool didPop, Object? result) async {
    if (didPop) return;
    final discard = await _confirm(
      'Discard changes',
      'You have unsaved changes. Leave anyway?',
    );
    if (discard && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final course = _course;
    if (course == null) {
      return const Scaffold(
        appBar: CustomAppBarCourse(title: 'Edit Information Course'),
        body: Center(child: Text('Course not found')),
      );
    }

    return BlocProvider(
      create: (_) => sl<EditInformationCourseCubit>(),
      child:
          BlocListener<EditInformationCourseCubit, EditInformationCourseState>(
            listener: (context, state) {
              if (state is EditInformationCourseSuccess) {
                // `true` tells the previous screen to refresh its list.
                Navigator.pop(context, true);
              } else if (state is EditInformationCourseFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            child: ValueListenableBuilder<bool>(
              valueListenable: _hasChanges,
              builder: (_, hasChanges, child) => PopScope(
                canPop: !hasChanges,
                onPopInvokedWithResult: _onPop,
                child: child!,
              ),
              child: Scaffold(
                appBar: const CustomAppBarCourse(
                  title: 'Edit Information Course',
                ),
                body: _buildForm(course),
              ),
            ),
          ),
    );
  }

  Widget _buildForm(CourseListItemEntity course) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(title: 'Status Course'),
            CustomChangeStatusCourse(course: course),
            const SectionTitle(title: 'Basic Information'),
            const SizedBox(height: 12),
            CourseTextField(
              text: 'Course Title',
              controller: _titleController,
              decoration: _fieldDecoration(hint: 'Enter course title'),
              validator: (v) => _validateRequired(v, 'Title'),
            ),
            const SizedBox(height: 16),
            CourseTextField(
              text: 'Description',
              controller: _descriptionController,
              decoration: _fieldDecoration(hint: 'Enter course description'),
            ),
            const SizedBox(height: 16),
            CourseThumbnailSection(
              thumbnailImage: _thumbnailImage,
              existingThumbnailUrl: course.thumbnail.url,
              onTap: _pickImage,
            ),
            const SizedBox(height: 16),
            _buildPriceSection(),
            const SizedBox(height: 32),
            _buildSaveButton(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceSection() {
    return ValueListenableBuilder<bool>(
      valueListenable: _isFree,
      builder: (_, isFree, __) => CoursePriceSection(
        priceController: _priceController,
        discountController: _discountController,
        isFree: _isFree,
        hasDiscount: _hasDiscount,
        freeUntil: _freeUntil,
        onPickFreeUntil: _pickFreeUntil,
        decorationTextField: _fieldDecoration(
          hint: 'Enter main price',
          prefixText: '\$ ',
          fillColor: isFree
              ? AppColors.textGray.withValues(alpha: 0.1)
              : AppColors.backGround,
        ),
        validationTextField: (v) => _isFree.value ? null : _validateMoney(v),
        decorationDiscount: _fieldDecoration(
          hint: 'Enter discount price',
          prefixText: '% ',
        ),
        validationDiscount: (v) => _validateMoney(
          v,
          mustBeBelow: double.tryParse(_priceController.text.trim()),
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return BlocBuilder<EditInformationCourseCubit, EditInformationCourseState>(
      builder: (context, state) {
        final isLoading = state is EditInformationCourseLoading;
        return ValueListenableBuilder<bool>(
          valueListenable: _hasChanges,
          builder: (_, hasChanges, __) => SaveButton(
            isLoading: isLoading,
            onPressed: hasChanges && !isLoading ? () => _save(context) : null,
          ),
        );
      },
    );
  }
}

// ───────────────────────── Shared helpers ─────────────────────────

OutlineInputBorder _border(Color color) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(8),
  borderSide: BorderSide(color: color),
);

InputDecoration _fieldDecoration({
  required String hint,
  String? prefixText,
  Color fillColor = AppColors.backGround,
}) {
  return InputDecoration(
    hintText: hint,
    prefixText: prefixText,
    filled: true,
    fillColor: fillColor,
    border: _border(AppColors.border),
    enabledBorder: _border(AppColors.border),
    focusedBorder: _border(AppColors.primaryDefault),
  );
}

String? _validateRequired(String? value, String field) =>
    (value == null || value.trim().isEmpty) ? '$field is required' : null;

String? _validateMoney(String? value, {double? mustBeBelow}) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  final number = double.tryParse(text);
  if (number == null || !number.isFinite || number <= 0) {
    return 'Enter a valid amount';
  }
  if (mustBeBelow != null && number >= mustBeBelow) {
    return 'Discount must be less than the main price';
  }
  return null;
}

// ───────────────────────── Widgets ─────────────────────────

class SaveButton extends StatelessWidget {
  const SaveButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDefault,
          foregroundColor: AppColors.backGroundWhite,
          disabledBackgroundColor: AppColors.textGray.withValues(alpha: 0.3),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: isLoading
            ? const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(
                'Save Changes',
                style: AppStyle.bodySemiBold.copyWith(
                  color: AppColors.backGroundWhite,
                ),
              ),
      ),
    );
  }
}
