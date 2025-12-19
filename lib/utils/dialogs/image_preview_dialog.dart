import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/CachedNetworkImage.dart';

void imagePreviewDialog(String item) {
  bool isUrl = item.isURL;
  Get.dialog(
    AlertDialog(
      backgroundColor: Colors.transparent,
      content: Stack(
        alignment: AlignmentDirectional.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: isUrl
                ? AppCachedNetworkImage(
              imageUrl: item,
            )
                : Image.file(
              File(item),
            ),
          ),
          Positioned(
            right: 10,
            top: 10,
            child: InkWell(
              onTap: () {
                Get.back();
              },
              child: Icon(Icons.close),
            ),
          )
        ],
      ),
    ),
  );
}