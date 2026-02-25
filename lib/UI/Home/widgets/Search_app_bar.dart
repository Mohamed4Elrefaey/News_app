
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/UI/Home/widgets/custom_text_field.dart';

import '../../../core/Cubit/Search/Search_Cubit.dart';

class SearchAppBar extends StatefulWidget  implements  PreferredSizeWidget{

 final TextEditingController controller = TextEditingController();
 String searchText = "" ;
 SearchAppBar({super.key});

 @override
 Size get preferredSize => Size.fromHeight(90);

  @override
  State<SearchAppBar> createState() => _SearchAppBarState();


}

class _SearchAppBarState extends State<SearchAppBar> {

  @override
  void dispose() {
    widget.controller.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: CustomTextField(
          controller: widget.controller,
          onChange: (value) {
            setState(() {
              widget.searchText = value ;
              context.read<SearchCubit>().setSearchText(value);
            });
          },
          closeBtn: () {
            widget.controller.clear();
            setState(() {
              widget.searchText = '';
            });
            FocusScope.of(context).unfocus(); // close keyboard
            context.read<SearchCubit>().closeSearch();
          },
      ),
    );
  }
}
