import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_application/core/colors_manager/colors_Manager.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/feature/tabs/radio_tab/custom_radio_tab.dart';
import 'package:islami_application/feature/tabs/radio_tab/tab_item.dart';
import 'package:islami_application/model/radio_model.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageManager.radioImage),
          fit: BoxFit.cover,),
      ),
      child: Column(
        children: [
         SafeArea(
             child: Image.asset(ImageManager.islamiImage)),
          DefaultTabController(
            length: RadioModel.radio.length,
            child: TabBar(
              indicatorColor: Colors.transparent,
              dividerColor: Colors.transparent,
              onTap: (index){
                selectedIndex = index;
                setState(() {
                  
                });
              },
               tabs: RadioModel.radio.map((radio) => TabItem(
    label: radio.name,
    isSelected: RadioModel.radio.indexOf(radio) == selectedIndex,
     selectedBgColor: ColorsManager.gold,
     unselectedBgColor:ColorsManager.lightBlack,
     selecteFgColor: ColorsManager.black,
    unselecteFgColor: ColorsManager.white),
    ).toList()
    ),
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsetsGeometry.zero,
              itemCount: 10,
    separatorBuilder: (context,index) => SizedBox(height: 10.h,),
    itemBuilder: (context, index) {
    bool isActive = index == 1;

    return CustomRadioTab(
    text: "Radio Ibrahim Al-Akdar",

    image: isActive
    ? AssetImage(ImageManager.waveSound)
        : AssetImage(ImageManager.footerMosque),

    playIcon: isActive
    ? SvgPicture.asset(RadioIcons.pause, width: 44, height: 44)
        : SvgPicture.asset(RadioIcons.playArrow, width: 44, height: 44),

    volume: isActive
    ? SvgPicture.asset(RadioIcons.volumeCross, width: 30, height: 30)
        : SvgPicture.asset(RadioIcons.volume, width: 30, height: 30),
    );
    },

    ),
          ),
    ]),
    );


  }
}

