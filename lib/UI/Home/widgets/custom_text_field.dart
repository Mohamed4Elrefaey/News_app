import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_app/core/resources/AssetsManager.dart';

class CustomTextField extends StatelessWidget {
  TextEditingController controller;
  ValueChanged<String>? onChange;
  VoidCallback closeBtn;

  CustomTextField({
    super.key,
    required this.controller,
    required this.onChange,
    required this.closeBtn,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62.h,
      child: TextFormField(
        onChanged: onChange,
        controller: controller,
        cursorColor: Theme.of(context).colorScheme.onPrimary,
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          color: Theme.of(context).colorScheme.onPrimary,
        ),
        decoration: InputDecoration(
          hintText: "Search",
          hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 18,
            color: Theme.of(context).colorScheme.onPrimary.withAlpha(120),
          ),
          prefixIcon: Padding(
            padding: REdgeInsetsDirectional.only(
              start: 16,
              top: 16,
              bottom: 16,
              end: 3,
            ),
            child: SvgPicture.asset(
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.onPrimary,
                BlendMode.srcIn,
              ),
              AssetsManager.search,
              width: 24.w,
              height: 24.h,
            ),
          ),
          suffixIcon: GestureDetector(
            onTap: closeBtn,
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: SvgPicture.asset(
                colorFilter: ColorFilter.mode(
                  Theme.of(context).colorScheme.onPrimary,
                  BlendMode.srcIn,
                ),
                AssetsManager.close,
                width: 24.w,
                height: 24.h,
              ),
            ),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 20.h),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.onPrimary,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.onPrimary,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}
