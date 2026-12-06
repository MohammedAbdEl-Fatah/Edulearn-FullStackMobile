import 'dart:developer';
import 'dart:io';

import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/feature/course/presentation/widget/custom_app_bar_course.dart';
import 'package:flutter/material.dart';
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

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _priceController;
  late final TextEditingController _discountController;

  // Only the price section listens to these, so toggling them
  // does not rebuild the whole screen.
  final ValueNotifier<bool> _isFree = ValueNotifier(false);
  final ValueNotifier<bool> _hasDiscount = ValueNotifier(false);
  final ValueNotifier<DateTime?> _freeUntil = ValueNotifier(null);

  File? _thumbnailImage;
  CourseListItemEntity? _course;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _priceController = TextEditingController();
    _discountController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_course != null) return;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is! CourseListItemEntity) return;

    _course = args;
    log("Editing course: ${args.title}");

    _titleController.text = args.title;
    // _descriptionController.text = args.description; // add to entity if missing
    _isFree.value = args.price == 0;
    _priceController.text = args.price == 0 ? '' : _formatNumber(args.price);

    // TODO: when your entity has discountPrice / freeUntil, set them here:
    // _hasDiscount.value = args.discountPrice != null;
    // _discountController.text = ...;
    // _freeUntil.value = args.freeUntil;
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
    super.dispose();
  }

  static String _formatNumber(num value) =>
      value % 1 == 0 ? value.toInt().toString() : value.toString();

  Future<void> _pickFreeUntil() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _freeUntil.value ?? now.add(const Duration(days: 7)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365 * 2)),
    );
    if (picked != null) _freeUntil.value = picked;
  }

  Future<void> _pickImage() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1200,
    );

    if (image == null || !mounted) return;

    setState(() {
      _thumbnailImage = File(image.path);
    });
  }

  void _onSave() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final isFree = _isFree.value;
    final price = isFree ? 0.0 : double.parse(_priceController.text.trim());
    final discount = (!isFree && _hasDiscount.value)
        ? double.parse(_discountController.text.trim())
        : null;

    // TODO: dispatch your cubit / use case with:
    // title, description, thumbnail, price, discount, freeUntil (if free)
    log(
      "save -> price: $price, discount: $discount, "
      "freeUntil: ${isFree ? _freeUntil.value : null}",
    );
  }

  @override
  Widget build(BuildContext context) {
    final course = _course;
    if (course == null) {
      return const Scaffold(
        appBar: CustomAppBarCourse(title: "Edit Information Course"),
        body: Center(child: Text("Course not found")),
      );
    }

    return Scaffold(
      appBar: const CustomAppBarCourse(title: "Edit Information Course"),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(title: "Status Course"),
              CustomChangeStatusCourse(course: course),
              const SectionTitle(title: "Basic Information"),
              const SizedBox(height: 12),
              CourseTextField(
                text: "Course Title",
                controller: _titleController,
                decoration: _fieldDecoration(hint: "Enter course title"),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Title is required"
                    : null,
              ),
              const SizedBox(height: 16),

              CourseTextField(
                text: "Description",
                controller: _descriptionController,
                decoration: _fieldDecoration(hint: "Enter course description"),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Description is required"
                    : null,
              ),
              const SizedBox(height: 16),
              CourseThumbnailSection(
                thumbnailImage: _thumbnailImage,
                existingThumbnailUrl: course.thumbnail.url,
                onTap: _pickImage,
              ),
              const SizedBox(height: 16),
              CoursePriceSection(
                priceController: _priceController,
                discountController: _discountController,
                isFree: _isFree,
                hasDiscount: _hasDiscount,
                freeUntil: _freeUntil,
                onPickFreeUntil: _pickFreeUntil,
                decorationTextField: _fieldDecoration(
                  hint: "Enter main price",
                  prefixText: "\$ ",
                  fillColor: _isFree.value
                      ? AppColors.textGray.withValues(alpha: 0.1)
                      : AppColors.backGround,
                ),
                validationTextField: (v) =>
                    _isFree.value ? null : _validateMoney(v),
                decorationDiscount: _fieldDecoration(
                  hint: "Enter discount price",
                  prefixText: "\$ ",
                ),
                validationDiscount: (v) => _validateMoney(
                  v,
                  mustBeBelow: double.tryParse(_priceController.text.trim()),
                ),
              ),
              const SizedBox(height: 32),
              SaveButton(onPressed: _onSave),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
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

String? _validateMoney(String? value, {double? mustBeBelow}) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return "Required";
  final number = double.tryParse(text);
  if (number == null || number <= 0) return "Enter a valid amount";
  if (mustBeBelow != null && number >= mustBeBelow) {
    return "Discount must be less than the main price";
  }
  return null;
}

// ───────────────────────── Widgets ─────────────────────────

class SaveButton extends StatelessWidget {
  const SaveButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDefault,
          foregroundColor: AppColors.backGroundWhite,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          "Save Changes",
          style: AppStyle.bodySemiBold.copyWith(
            color: AppColors.backGroundWhite,
          ),
        ),
      ),
    );
  }
}
