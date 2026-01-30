import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/feature/tabs/model/tasbeha_model.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int index = 0 ;
  int counter = 0;
  double turns = 0.0;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageManager.sebhaImage),
        fit: BoxFit.cover
      ),
      ),
      child: Column(
        children: [
          SafeArea(
              child: Image.asset(ImageManager.islamiImage)),
          SizedBox(height: 16.h,),
          Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى ",style: TextStyle(color: Colors.white,fontSize: 36.sp),),
          SizedBox(height:16.h,),
          Spacer(
          ),
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              InkWell(
                onTap: onSebhaTab,
                child: AnimatedRotation(
                  turns: turns ,
                  duration: Duration(milliseconds: 250),
                  onEnd: (){

                  },
                  child: Image.asset(ImageManager.sebhaBody,width:379.w,height: 381.h,
                  fit: BoxFit.contain,),
                ),
              ),
              Positioned(
                top: -80.h,
                  child: Image.asset(
                    ImageManager.headerSebha,
                    width:145.w,
                    height: 86.h,
                    fit: BoxFit.contain,
                  ),
                ),
             // ),
             Column(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Text(TasbehaModel.Azkar[index],style: TextTheme.of(context).bodyLarge,),
                 SizedBox(height: 20,),
                 Text(counter.toString(),style: TextTheme.of(context).bodyLarge,),
               ],
             )
            ],
          ),
          Spacer(),
      ]),
      );
  }
  void onSebhaTab(){
    setState(() {
      turns +=0.04;
      counter++;
      if(counter>99){
        counter=0;
        index = 0;
        return;
      }
      if(counter %33 == 0 ){
        index++;
      }
      if(index >= TasbehaModel.Azkar.length){
        index=0;
      }
    });
  }
}
