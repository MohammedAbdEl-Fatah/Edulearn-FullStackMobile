import 'package:edulearn_mobile/core/theme/extension.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/widgets/custom_upload_item.dart';
import '../widget/item_uploading_video.dart';
import '../widget/item_video.dart';

class VideoScreen extends StatelessWidget {
  VideoScreen({super.key});
  final ValueNotifier<bool> isUploaded = ValueNotifier<bool>(false);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomUploadItem(
          onTap: () {
            //TODO implement upload video
            isUploaded.value = !isUploaded.value;
          },
          text: "Upload Video",
        ),

        //bar loading upload
        ValueListenableBuilder(
          valueListenable: isUploaded,
          builder: (context, value, child) {
            if (value) {
              return const LinearProgressIndicator();
            }
            return const SizedBox.shrink();
          },
        ),
        const ItemUploadingVideo(
          videoName: "visual-hierarchy.mp4",
          uploadedSize: "84 MB",
          totalSize: "124 MB",
          progress: 0.68,
          remainingTime: "About 20 seconds remaining",
        ),
        //all video  - button sort order video
        SizedBox(height: context.h(8)),
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            const Text("All Video", style: AppStyle.h3Bold),
            TextButton(
              onPressed: () {
                //TODO implement sort video screen
              },
              child: Text(
                "Sort Video",
                style: AppStyle.smallBold.copyWith(
                  color: AppColors.primaryDefault,
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) {
              return ItemVideo(
                index: index + 1,
                onPressed: () {
                  //TODO implement delete video
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
