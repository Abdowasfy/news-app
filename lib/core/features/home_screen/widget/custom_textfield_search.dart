import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/features/widgets/custom_text_field.dart';
import 'package:news_app/core/routing/app_routes.dart';

class CustomTextfieldSearch extends StatefulWidget {
  const CustomTextfieldSearch({super.key});

  @override
  State<CustomTextfieldSearch> createState() => _CustomTextfieldSearchState();
}

class _CustomTextfieldSearchState extends State<CustomTextfieldSearch> {
  bool showTextField = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        showTextField
            ? CustomTextField(
                hintText: "search".tr(),
                width: 200,
                onFieldSubmitted: (value) {
                  GoRouter.of(context).pushNamed(AppRoutes.searchResultScreen,extra: value);
            
                },
              )
            : const SizedBox.shrink(),
        IconButton(
          onPressed: () {
            setState(() {
              showTextField = !showTextField;
            });
          },
          icon: Icon(Icons.search, color: Color(0xff231F20)),
        ),
      ],
    );
  }
}
