import 'package:flutter/material.dart';

import '../../../../core/widgets/custom_upload_item.dart';
import '../widget/custom_date_filed_assignment.dart';
import '../widget/custom_info_file_assignment.dart';
import '../widget/custom_text_feild_assignment.dart';

class AssegnmentScreen extends StatelessWidget {
  AssegnmentScreen({super.key});
  final ValueNotifier<bool> isUploaded = ValueNotifier<bool>(false);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        CustomUploadItem(
          onTap: () {
            //after uploaded make isUploaded is true
            isUploaded.value = !isUploaded.value;
          },
          text: "Upload Assignment File",
        ),

        //item file when uploaded show its
        ValueListenableBuilder(
          valueListenable: isUploaded,
          builder: (context, value, child) => value
              ? const CustomInfoFileAssignment()
              : const SizedBox.shrink(),
        ),

        //title of assignment
        const CustomTextfieldAssignment(
          title: "Assignment title",
          hintTitle: "Title",
        ),
        //due of assignment
        const CustomDateFieldAssignment(),
      ],
    );
  }
}
